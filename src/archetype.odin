package main

import ba "core:container/bit_array"

Signature :: ba.Bit_Array
Archetypes_Map :: map[^Signature]Archetype
Components_Table_Map :: map[typeid]Components_Table

Archetype :: struct {
	components: Components_Table_Map,
	entities:   []Entity_ID,
	count:      int,
}

init_archetype :: proc(
	self: ^Archetype,
	types: []typeid,
	capacity: int,
) {
	self.components = make(
		Components_Table_Map,
		len(types),
	)

	for type in types {
		self.components[type] = make(
			Components_Table,
			capacity * size_of(type),
		)
	}

	self.entities = make([]Entity_ID, capacity)
}


add_entity :: proc(
	self: ^Archetype,
	handle: Entity_ID,
	components: []any,
) {

}
