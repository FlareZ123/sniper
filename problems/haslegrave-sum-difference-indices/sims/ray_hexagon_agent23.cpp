// Classify hexagon-rigid nonscalar palettes and replay the one exceptional case.
// Compile C++17 with assertions enabled; stdin from ray_catalogue_agent23.py.
#include <bits/stdc++.h>
using namespace std; using ll=long long; using E=array<int,3>; using F=pair<int,int>;
const ll BASE=16384;
array<ll,5> P;
int colour(ll p){auto i=find(P.begin(),P.end(),p);return i==P.end()?-1:int(i-P.begin());}
vector<E> face(int i,int j){return {{1,i,j},{0,i+1,j},{2,i+1,j},{1,i,j+1},{0,i,j+1},{2,i,j}};}
vector<F> faces(E e){vector<F>v;for(int i=e[1]-1;i<=e[1];i++)for(int j=e[2]-1;j<=e[2];j++){auto a=face(i,j);if(find(a.begin(),a.end(),e)!=a.end())v.push_back({i,j});}assert(v.size()==2);return v;}
E opposite(E e,F f){auto a=face(f.first,f.second);int z=find(a.begin(),a.end(),e)-a.begin();assert(z<6);return a[(z+3)%6];}
// Check every induced six-cycle; the root is V with coordinate zero.
bool rigid(){array<int,6>c{};array<ll,6>x{};auto rec=[&](auto&&self,int i)->bool{
    if(i==5){int z=colour(x[5]);if(z<0||z==c[4]||z==c[0])return false;c[5]=z;return c[0]!=c[3]||c[1]!=c[4]||c[2]!=c[5];}
    for(int a=0;a<5;a++){if(i&&a==c[i-1])continue;ll q=x[i]+(i%2?-P[a]:P[a]);int j=i+1;bool ok=true;
        for(int k=0;k<j;k++){if(k%2==j%2){if(x[k]==q){ok=false;break;}}
            else if(j-k!=1&&!(j==5&&k==0)&&colour(j%2?q-x[k]:x[k]-q)>=0){ok=false;break;}}
        if(ok){c[i]=a;x[j]=q;if(self(self,j))return true;}}
    return false;};return !rec(rec,0);
}
struct G{
    int W,H,N;set<E>D;set<F>B;
    vector<E>edges;map<E,int>id;vector<vector<pair<int,int>>>adj;vector<int>parent,mask;vector<char>ray;
    int root(int i){return parent[i]==i?i:parent[i]=root(parent[i]);}
    bool access(E e){for(auto f:faces(e)){E cur=e;bool open=true;for(int z=0;z<2*(W+H)+5;z++){
        if(B.count(f)){open=false;break;}cur=opposite(cur,f);auto v=faces(cur);f=v[0]==f?v[1]:v[0];}if(open)return true;}return false;}
    G(int L):W(2*L+2),H(4),N(2*W*H),D{{1,0,1},{1,L,2},{1,2*L,1}},adj(N){assert(L==3);for(E e:D)for(auto f:faces(e)){assert(f.first>=0&&f.first<W-1&&f.second>=0&&f.second<H-1);assert(B.insert(f).second);}
        for(int k=0;k<3;k++)for(int i=0;i<W-(k==1);i++)for(int j=0;j<H-(k==2);j++){
            E e={k,i,j};if(D.count(e))continue;int z=edges.size();id[e]=z;edges.push_back(e);
            int v=i*H+j,u=W*H+(i+(k==1))*H+j+(k==2);adj[v].push_back({u,z});adj[u].push_back({v,z});}
        parent.resize(edges.size());iota(parent.begin(),parent.end(),0);
        for(int z=0;z<(int)edges.size();z++)for(auto f:faces(edges[z]))if(!B.count(f)){
            auto it=id.find(opposite(edges[z],f));if(it!=id.end())parent[root(z)]=root(it->second);}
        ray.resize(edges.size());for(int z=0;z<(int)edges.size();z++)if(access(edges[z]))ray[root(z)]=1;
        array<int,3>counts{};for(int z=0;z<(int)edges.size();z++){auto e=edges[z];if(ray[root(z)])counts[e[0]]++;if(e[0]<2||e[1]==0)assert(ray[root(z)]);}
        assert(counts[0]&&counts[1]&&counts[2]);
        vector<int>q{0};vector<char>seen(N);seen[0]=1;for(int i=0;i<(int)q.size();i++)for(auto[u,e]:adj[q[i]])if(!seen[u])seen[u]=1,q.push_back(u);assert(q.size()==N);
        mask.resize(edges.size(),31);
    }
    void partition(array<int,3>m){fill(mask.begin(),mask.end(),31);for(int z=0;z<(int)edges.size();z++)if(ray[root(z)])mask[root(z)]=m[edges[z][0]];}
};
struct Solver{
    G&g;vector<char>known;vector<ll>x;vector<int>usedColor;unordered_map<ll,int>occ[2];ll nodes=0;int count=0;
    Solver(G&g):g(g),known(g.N),x(g.N),usedColor(g.edges.size(),-1){}
    bool shore(int v){return v>=g.N/2;}
    int avail(int e){int r=g.root(e);return usedColor[r]<0?g.mask[r]:1<<usedColor[r];}
    bool ok(int v,ll z){int s=shore(v);if(occ[s].count(z))return false;int n=0,need=0;
        for(ll p:P)n+=occ[!s].count(z+(s?-p:p));
        for(auto[u,e]:g.adj[v])if(known[u]){need++;int c=colour(s?z-x[u]:x[u]-z);if(c<0||!(avail(e)>>c&1))return false;}
        return n==need;}
    bool dfs(){nodes++;if(count==g.N)return true;int best=-1,nb=6,bdeg=-1;array<ll,5>poss{};
        for(int v=0;v<g.N;v++)if(!known[v]){int k=-1,e=-1,aa=0;
            for(auto[u,f]:g.adj[v])if(known[u]){if(k<0||__builtin_popcount(avail(f))<__builtin_popcount(avail(e)))k=u,e=f;aa++;}
            if(k<0)continue;array<ll,5>q{};int na=0;for(int c=0;c<5;c++)if(avail(e)>>c&1){ll z=x[k]+(shore(v)?P[c]:-P[c]);if(ok(v,z))q[na++]=z;}
            if(!na)return false;int deg=2*aa+g.adj[v].size();if(na<nb||(na==nb&&deg>bdeg)){best=v;nb=na;poss=q;bdeg=deg;if(na==1)break;}}
        assert(best>=0);known[best]=1;count++;int s=shore(best);
        for(int k=0;k<nb;k++){ll z=poss[k];x[best]=z;occ[s][z]=best;vector<int>change;bool good=true;
            for(auto[u,e]:g.adj[best])if(known[u]){int c=colour(s?z-x[u]:x[u]-z),r=g.root(e);
                assert(c>=0);if(usedColor[r]<0)usedColor[r]=c,change.push_back(r);else if(usedColor[r]!=c){good=false;break;}}
            bool ans=good&&dfs();for(int r:change)usedColor[r]=-1;occ[s].erase(z);if(ans){known[best]=0;count--;return true;}}
        known[best]=0;count--;return false;
    }
    bool run(){int v=0;for(int i=1;i<g.N;i++)if(g.adj[i].size()>g.adj[v].size())v=i;known[v]=1;count=1;occ[shore(v)][0]=v;return dfs();}
};
bool unique3(){set<ll>S;for(int a=0;a<5;a++)for(int b=a;b<5;b++)for(int c=b;c<5;c++)if(!S.insert(P[a]+P[b]+P[c]).second)return false;return true;}
int main(){G g(3);int rank,k;array<int,5>total{},rig{},uniq{},exc{};ll nodes=0;set<pair<int,vector<int>>>seen;
    while(cin>>rank>>k){assert(rank>=2&&rank<=4&&k==(rank==4?0:rank==3?5:6));vector<int>key(k);for(int&x:key)assert(bool(cin>>x));
        assert(seen.insert({rank,key}).second);for(ll&z:P){z=0;ll m=1;for(int j=0;j<rank;j++){int x;assert(bool(cin>>x));assert(abs(x)<=(rank==2?50:rank==3?5:1));z+=m*x;m*=BASE;}}assert(set<ll>(P.begin(),P.end()).size()==5);total[rank]++;
        bool u=unique3(),r=rigid();assert(!u||r);uniq[rank]+=u;rig[rank]+=r;if(!r||u)continue;exc[rank]++;
        assert(rank==2&&key==vector<int>({0,1,-2,1,-2,2}));ll nn=0;int tested=0;
        for(int a=0;a<5;a++){int m0=1<<a;for(int m1=1;m1<31;m1++)if(!(m0&m1)&&(m0|m1)!=31){int m2=31^m0^m1;if(m1>m2)continue;bool done=false;tested++;
            for(auto m:{array<int,3>{m0,m1,m2},array<int,3>{m0,m2,m1}}){g.partition(m);Solver s(g);bool yes=s.run();nn+=s.nodes;if(!yes){done=true;break;}}
            assert(done);}}
        assert(tested==35);nodes+=nn;cout<<"exception";for(int x:key)cout<<' '<<x;cout<<" UNSAT all "<<tested<<" partitions, nodes "<<nn<<'\n';
    }
    assert(total[4]==1&&total[3]==25&&total[2]==3436);assert(uniq[4]==1&&uniq[3]==19&&uniq[2]==2593);assert(rig[4]==1&&rig[3]==19&&rig[2]==2594);assert(exc[2]==1&&exc[3]==0&&exc[4]==0);
    for(int r=4;r>=2;r--)cout<<"rank "<<r<<" total "<<total[r]<<" unique triples "<<uniq[r]<<" hex-rigid "<<rig[r]<<" exceptional "<<exc[r]<<'\n';
    cout<<"PASS 2614 nonscalar exclusions (2613 analytic + one exact exceptional palette); 848 remain; "<<nodes<<" local DFS nodes\n";
}
