function water(h)
    n = length(h)
    n < 3 && return 0

    left = copy(h)
    for i in 2:n
        left[i] = max(left[i-1], h[i])
    end

    right = copy(h)
    for i in (n-1):-1:1
        right[i] = max(right[i+1], h[i])
    end

    total = 0
    for i in 1:n
        level = min(left[i], right[i])
        total += level - h[i]
    end
    return total
end

function main()
    h = parse.(BigInt, split(readline()))
    if any(x -> x < 0, h)
        error("Heights must be nonnegative")
    end
    println(water(h))
end

if abspath(PROGRAM_FILE) == @__FILE__
    main()
end
