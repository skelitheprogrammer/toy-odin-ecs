package main

NULL_ID :: -1

Handle :: bit_field u64 {
	id:  int  | 56,
	gen: uint | 8,
}

Handle_Storage :: struct {
	handles:      []Handle,
	handle_count: int,
	freed_queue:  []int,
	freed_count:  int,
}

init_storage :: proc(self: ^Handle_Storage, cap: int) {
	self.handles = make([]Handle, cap)
	self.freed_queue = make([]int, cap)
}

add :: proc(self: ^Handle_Storage) -> (handle: Handle) {
	if (self.freed_count > 0) {
		self.freed_count -= 1
		index := self.freed_queue[self.freed_count]
		self.freed_queue[self.freed_count] = NULL_ID

		handle = self.handles[index]
		handle.id = index
		handle.gen += 1
	} else {
		handle = self.handles[self.handle_count]
		handle.id = self.handle_count
		self.handle_count += 1
	}
	return

}

remove :: proc(self: ^Handle_Storage, handle: Handle) {
	self.handles[handle.id].id = NULL_ID
	self.freed_queue[self.freed_count] = handle.id
	self.freed_count += 1
}
