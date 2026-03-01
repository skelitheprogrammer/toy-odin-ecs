package main

Registry :: struct {
	entities:       Handle_Storage,
	components_map: Components_Map,
	archetypes:     Archetypes_Map,
	queries:        map[^Signature]Query,
}
init_registry :: proc(
	reg: ^Registry,
	entities_cap: int = 8,
) {
	init_storage(&reg.entities, entities_cap)
	reg.components_map = make(Components_Map)
	reg.archetypes = make(Archetypes_Map)
}

create_entity :: proc(
	reg: ^Registry,
	components: []any,
) -> Entity_ID {
	handle := add(&reg.entities)

	types := make([]typeid, len(components))

	for component, i in components {
		types[i] = component.id
		register_component(
			&reg.components_map,
			component.id,
		)
	}

	signature: Signature
	init_signature(&reg.components_map, &signature, types)

	archetype: Archetype
	init_archetype(&archetype, types, COMPONENT_TYPE_CAP)
	reg.archetypes[&signature] = archetype

	for component in components {
		set_component(
			&reg.archetypes[&signature].components[component.id],
			component,
			handle.id,
		)
	}

	return handle

}
