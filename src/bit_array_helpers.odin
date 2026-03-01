package main
import "base:intrinsics"
import ba "core:container/bit_array"

and :: proc(a, b: ^ba.Bit_Array) -> []u64 {

	dest := ba.create(a.length)
	for i := 0; i < len(a.bits); i += 1 {
		dest.bits[i] = a.bits[i] & b.bits[i]
	}

	return dest.bits[:]
}

count_ones :: proc(bits: []u64) -> u64 {

	count: u64 = 0
	for bit in bits {
		count += intrinsics.count_ones(bit)
	}

	return count
}
