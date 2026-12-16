// Canonical augmentation: enumerate all extensions of a representative by one vertex.
// A canonical code uses equitable color refinement and permutations within final cells.
using U64=uint64_t;
U64 canonical_graph(const vector<U>& adj){
 int m=adj.size();vector<int> c(m,0),nc(m),order(m);iota(order.begin(),order.end(),0);
 for(;;){vector<vector<int>> sig(m);for(int i=0;i<m;i++){sig[i].push_back(c[i]);for(int j=0;j<m;j++)if(adj[i]>>j&1)sig[i].push_back(c[j]+1);sort(sig[i].begin()+1,sig[i].end());}sort(order.begin(),order.end(),[&](int a,int b){return sig[a]<sig[b];});int k=0;for(int j=0;j<m;j++){if(j&&sig[order[j]]!=sig[order[j-1]])k++;nc[order[j]]=k;}if(nc==c)break;c=nc;}
 vector<vector<int>> cells;for(int i:order){if(cells.empty()||c[cells.back()[0]]!=c[i])cells.push_back({});cells.back().push_back(i);}for(auto& cell:cells)sort(cell.begin(),cell.end());
 U64 best=UINT64_MAX;vector<int> p;
 function<void(int)> rec=[&](int j){if(j==(int)cells.size()){U64 a=0;int k=0;for(int x=0;x<m;x++)for(int y=x+1;y<m;y++,k++)if(adj[p[x]]>>p[y]&1)a|=1ull<<k;best=min(best,a);return;}auto& cell=cells[j];do{for(int i:cell)p.push_back(i);rec(j+1);p.resize(p.size()-cell.size());}while(next_permutation(cell.begin(),cell.end()));};rec(0);return best;
}
vector<U> decode_graph(int m,U64 a){vector<U> adj(m);int k=0;for(int x=0;x<m;x++)for(int y=x+1;y<m;y++,k++)if(a>>k&1){adj[x]|=1u<<y;adj[y]|=1u<<x;}return adj;}
vector<Hgraph> outside_fast(int m){
 vector<U64> all={0};for(int n=2;n<=m;n++){unordered_set<U64> next;for(auto a:all){auto adj=decode_graph(n-1,a);adj.push_back(0);for(U b=0;b<(1u<<(n-1));b++){adj[n-1]=b;for(int i=0;i<n-1;i++){adj[i]&=(1u<<(n-1))-1;if(b>>i&1)adj[i]|=1u<<(n-1);}next.insert(canonical_graph(adj));}}all.assign(next.begin(),next.end());sort(all.begin(),all.end());cerr<<"canonical outside "<<n<<" count="<<all.size()<<endl;}
 vector<Hgraph> v;for(auto a:all){Hgraph h{m,__builtin_popcountll(a),decode_graph(m,a),{}};vector<int> p(m);iota(p.begin(),p.end(),0);stable_sort(p.begin(),p.end(),[&](int a,int b){return __builtin_popcount(h.adj[a])>__builtin_popcount(h.adj[b]);});vector<U> adj(m);for(int j=0;j<m;j++)for(int k=0;k<m;k++)if(h.adj[p[j]]>>p[k]&1)adj[j]|=1u<<k;h.adj=adj;vector<bool> cl(1<<m);cl[0]=true;for(int t=1;t<(1<<m);t++){int a=__builtin_ctz(t),s=t&(t-1);if((cl[t]=cl[s]&&((h.adj[a]&s)==(U)s)))h.cl.push_back(t);}v.push_back(h);}return v;
}
