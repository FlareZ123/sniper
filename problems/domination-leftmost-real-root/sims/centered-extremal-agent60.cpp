// Exact centered disk test. Build in the same directory as the pinned A49
// enumerator (blob 805631c0539ca90ce25b7019b3765530e5eaa822):
// g++ -std=c++17 -O3 centered-extremal-agent60.cpp -o check-centered
// ./check-centered > centered.out 2> centered-coeffs.txt
#define main agent49_old_main
#include "connected-extremal-agent49.cpp"
#undef main

vector<int> shiftMinusOne(const vector<int>& c){
    int n=c.size()-1;vector<int> d(n+1);
    for(int i=0;i<=n;++i){int b=1;for(int j=0;j<=i;++j){d[j]+=((i-j)%2?-1:1)*b*c[i];b=b*(i-j)/(j+1);}}
    return d;
}
Graph cycleGraph(int n){Graph g(n);for(int i=0;i<n;++i)g[i]=(1u<<((i+n-1)%n))|(1u<<((i+1)%n));return canonical(g);}
int main(){
    const map<int,int> P={{4,170},{5,190},{6,214},{7,262},{8,307},{9,350},{10,391},{11,430},{12,469}};
    const int tree_counts[]={0,1,1,1,2,3,6,11,23,47,106,235,551};
    set<Graph> trees{{0}};
    for(int n=2;n<=12;++n){
        set<Graph> next;
        for(const auto& g:trees)for(int u=0;u<n-1;++u){Graph h=g;h[u]|=1u<<(n-1);h.push_back(1u<<u);next.insert(canonical(h));}
        trees=move(next);assert(trees.size()==(size_t)tree_counts[n]);if(n<4)continue;
        const int p=P.at(n),q=100;
        if(n>=6)assert(ipow(p,n-3)<q*ipow(p+q,n-4));
        if(n==4)assert(p*p<3*q*q);
        if(n==5){cpp_int b=q*q,a=p*p;assert(b*b*b+2*b*b*a+3*b*a*a-a*a*a>0);}
        Bound bound(n,p,q);auto S=star(n), B=n>=6?broom(n):cycleGraph(n);
        set<Graph> layer;for(const auto& g:trees)if(n<6||bound.unsafe(g))layer.insert(g);
        size_t count=0;set<vector<int>> polys;
        cout<<"n="<<n<<" s="<<p<<"/"<<q<<" initial="<<layer.size()<<endl;
        for(int e=n-1;!layer.empty();++e){
            set<Graph> nextlayer;
            for(const auto& g:layer){
                ++count;
                if(g!=S&&g!=B){auto c=domination(g);if(polys.insert(c).second){
                    auto d=shiftMinusOne(c);
                    if(!disk(d,p,q)){cerr<<"FAIL n="<<n<<" graph ";printgraph(g);return 1;}
                    // Print literal unshifted coefficients for independent Lean shift+Schur check.
                    cerr<<n<<" "<<p<<" "<<q;for(int a:c)cerr<<" "<<a;cerr<<"\n";
                }}
                for(int u=0;u<n;++u)for(int v=u+1;v<n;++v)if(!(g[u]>>v&1)){
                    Graph h=g;h[u]|=1u<<v;h[v]|=1u<<u;
                    if(n<6||bound.unsafe(h))nextlayer.insert(canonical(h));
                }
            }
            layer=move(nextlayer);
        }
        cout<<"PASS n="<<n<<" graphs="<<count<<" distinct checked polynomials="<<polys.size()<<endl;
    }
}
