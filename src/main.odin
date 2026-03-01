package main

import ba "core:container/bit_array"
import "core:fmt"

COMPONENT_TYPE_CAP :: 255

Entity_ID :: Handle

Query :: struct {
	archetypes: []Archetype,
}


init_signature :: proc(
	cmap: ^Components_Map,
	signature: ^Signature,
	types: []typeid,
) {
	ok := ba.init(signature, COMPONENT_TYPE_CAP)

	if !ok {
		free(signature)
	}

	for type in types {
		id := cmap[type]
		ba.unsafe_set(signature, id)
	}
}

import "base:intrinsics"
import "core:reflect"

Position :: distinct [2]f32
Speed :: distinct f32
Name :: distinct string

Player :: struct {
	pos:             Position,
	spd:             Speed,
	using signature: ^Signature,
}


main :: proc() {
	entities: Handle_Storage
	init_storage(&entities, 3)

	types := []typeid{Position, Speed}

	cmap := new(Components_Map)
	for type in types {
		register_component(cmap, type)
	}

	amap := new(Archetypes_Map)

	player_archetype: Archetype
	init_archetype(&player_archetype, types, 1)

	player_entity_handle := add(&entities)


}
