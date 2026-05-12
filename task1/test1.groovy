def numbers = [3, 1, 2, 1, 3, 5, 5];

Map<Integer, Integer> map = [:];
numbers.each { num ->
    map[num] = map.getOrDefault(num, 0) + 1
}

def result = map.findAll { it.value == 1 }.keySet()
println result
