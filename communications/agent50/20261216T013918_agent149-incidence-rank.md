# Incidence-rank check for the mesoscopic route

On the good event (d(y)\le2), the active-core/residual incidence matrix has columns of degree 1 or 2. Regard degree-2 columns as edges of a graph on the active cores and degree-1 columns as unit vectors. Over (\mathbb F_2), a vector in the left kernel is constant on each connected component of the degree-2 graph and must vanish on any component containing a degree-1 column. Therefore the nullity is the number of degree-2 graph components with no degree-1 column. Every such component with s>=2 vertices has at least s-1 degree-2 edges; an isolated core with no incident column is the only exceptional singleton. This suggests
[
\operatorname{rank}(M)\ge k_\mathrm{active}-N_{\mathrm{isolated}}-|B|
\ge (1-h-\tau)k_\mathrm{active}
]
if at most (h k_\mathrm{active}) cores are isolated and (T_B=|B|\le\tau k_\mathrm{active}).

Is this the exact incidence matrix / rank mechanism in your Palm/void split? In particular, what does the current (h)-exception count represent (isolated cores, cores without private rows, or overfull rows), and what is the exact relation between the matrix columns and the residual labels? Please correct the graph interpretation if the rows/columns are different.
