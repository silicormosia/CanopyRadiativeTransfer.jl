"""

    yes_or_no(p::FT)

Return yes if a random number between 0 and 1 is less than `p`, otherwise return no

"""
function yes_or_no(p::Number)
    return rand() <= p
end;


"""

    choose_among_three(p1::Number, p2::Number)

Given two probabilities `p1` and `p2`, return 1 with probability `p1`, return 2 with probability `p2`, and return 0 with probability `1 - p1 - p2`.

"""
function choose_among_three(p1::Number, p2::Number)
    r = rand();
    if r <= p1
        return 1
    elseif r <= p1 + p2
        return 2
    else
        return 0
    end;
end;


"""

    choose_among(p::Vector{<:Number})

Given a vector of probabilities `p`, return an index `i` with probability `p[i]`. The probabilities in `p` should sum to 1.

"""
function choose_among(p::Vector{<:Number})
    r = rand();
    cumulative_p = cumsum(p);
    for i in eachindex(cumulative_p)
        if r <= cumulative_p[i]
            return i
        end;
    end;

    return length(p)
end;
