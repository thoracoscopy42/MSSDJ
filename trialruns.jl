using Plots

t = 0:0.001:2

function SBM(t)

    U = randn(length(t)-1)

    dt = diff(t)
    dW = sqrt.(dt) .* U

    W = [0; cumsum(dW)]

    return W
end

# trajektorie = [SBM(t) for i in 1:10]

# Fw = hcat(trajektorie...)

# display(plot(t,Fw))

function ABM(y0, a, b, t)

    
    W = y0 .+ a .* t .+ b .* SBM(t)

    return W
end

# Fw = ABM(10,-0.02,0.25,t)

# display(plot(t,Fw))

function GBM(y0, a, b, t)

    W           = SBM(t)
    drift       = (a-b^2/2) .* t
    diffusion   = b .* SBM(t)

    X = y0 .* exp.(drift .+ diffusion)
    return X
end

Fw = GBM(-10,-0.02,0.25,t)

display(scatter(t,Fw))