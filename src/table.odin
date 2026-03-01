package main
import "core:mem"

Components_Map :: map[typeid]int

Components_Table :: []byte


register_component :: proc(
	cmap: ^Components_Map,
	type: typeid,
) {
	elem, ok := cmap[type]

	if !ok {
		elem = len(cmap)
		cmap[type] = elem
	}
}

set_component :: proc(
	table: ^Components_Table,
	component: any,
	index: int,
) {
	size := size_of(component.id)
	start := index * size
	end := size * (index + 1)


	mem.copy(
		raw_data(table[start:end]),
		raw_data(mem.any_to_bytes(component)),
		size,
	)
}


get_component :: proc(
	table: ^Components_Table,
	$T: typeid,
	index: int,
) -> ^T {
	size := size_of(T)
	start := index * size
	end := size * (index + 1)

	return cast(^T)(raw_data(table[start:end]))

}
