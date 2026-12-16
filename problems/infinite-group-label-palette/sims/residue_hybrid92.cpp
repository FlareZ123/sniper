// Agent 92, 2026-12-10. Exact finite certificate for residue-hybrid theorem.
// g++ -std=c++17 -O3 residue_hybrid92.cpp -o check && ./check
// No randomized steps, no input files, no external libraries. Assertions required.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using Mask=uint64_t;
using Bits=vector<uint64_t>;
constexpr int Q=6, M=3, B=4, K=16, R=4, LL=19;
struct P {
    int b,x,y,r;
    int get(int c) const { assert(c!=b); return c==(b+1)%3?x:y; }
};
vector<P> Pts;
int N,L,W,NS;
vector<int> fullIndex(3*B*B*Q,-1);
vector<array<int,3>> labels;
int code(int x,int y){return x*B+y;}
int idx(int b,int x,int y,int r){return ((b*B+x)*B+y)*Q+r;}
int mod(int x){return (x%Q+Q)%Q;}
int gcd3(int a,int b,int c){return gcd(gcd(abs(a),abs(b)),abs(c));}
// All nonzero marker differences have prime factors only 2,3.
// The two tests below imply primitive literal count differences.
bool safe(const P&p,initializer_list<int> cs){
    int x=0,y=0;
    for(int c:cs){x+=(c==(p.b+1)%3);y+=(c==(p.b+2)%3);}
    return (p.x!=x||p.y!=y)&&gcd3(p.x-x,p.y-y,mod(p.r-(int)cs.size()))==1;
}
bool direct(const P&p,const P&q){
    if(p.b==q.b) return (p.x!=q.x||p.y!=q.y)&&gcd3(p.x-q.x,p.y-q.y,mod(p.r-q.r))==1;
    for(int c=0;c<3;c++)if(c!=p.b&&c!=q.b){
        int a=p.get(c)-q.get(c);return a!=0&&gcd(abs(a),mod(p.r-q.r))==1;
    }
    return false;
}
// Nonbulk load (x,y) is bit x*4+y. All sums are componentwise, no carry.
Mask loads(const P&p,const vector<int>& colors,int n){
    Mask cur=1;
    while(n--){Mask nxt=0;
        for(Mask v=cur;v;v&=v-1){int h=__builtin_ctzll(v),x=h/B,y=h%B;
            for(int c:colors){int a=x+(c==(p.b+1)%3),b=y+(c==(p.b+2)%3);
                if(a<=p.x&&b<=p.y)nxt|=1ULL<<code(a,b);}}
        cur=nxt;
    }return cur;
}
Mask add(const P&p,Mask a,Mask b){
    Mask z=0;for(;a;a&=a-1){int h=__builtin_ctzll(a),x=h/B,y=h%B;
        for(Mask t=b;t;t&=t-1){int j=__builtin_ctzll(t),u=j/B,v=j%B;
            if(x+u<=p.x&&y+v<=p.y)z|=1ULL<<code(x+u,y+v);}}
    return z;
}
Mask complement(const P&p,Mask a){
    Mask z=0;for(;a;a&=a-1){int h=__builtin_ctzll(a),x=h/B,y=h%B;
        if(x<=p.x&&y<=p.y)z|=1ULL<<code(p.x-x,p.y-y);}return z;
}
Mask branches(const P&p,int n){
    // n=3 represents >=3 branches. Additional branch ports are bulk.
    if(n==3&&!safe(p,{p.b}))return 0;
    vector<int> g;for(int z=0;z<3;z++)if(safe(p,{z}))g.push_back(z);
    return loads(p,g,n);
}
void prepare_profiles(){
    for(int b=0;b<3;b++)for(int x=0;x<=M;x++)for(int y=0;y<=M;y++)for(int r=0;r<Q;r++){
        P p{b,x,y,r};int g=0;for(int z=0;z<3;z++)g+=safe(p,{b,z});
        if(g>=2){fullIndex[idx(b,x,y,r)]=Pts.size();Pts.push_back(p);}
    }N=Pts.size();assert(N==282);
    // d=direct, l=min(3,ordinary L2 multiplicity), e=eligible multiplicity.
    // e=2 is permitted only with d=0 and l<3; e is never clipped.
    for(int d=0;d<2;d++)for(int l=0;l<=3;l++){
        labels.push_back({d,l,1});if(d==0&&l<3)labels.push_back({d,l,2});}
    L=labels.size();assert(L==11);
}
// Boundary-state path automaton. p>=0: exact marker profile + outward port.
// p=-1: bare degree-two vertex with two exact colours (port,other).
struct State{int p,port,other;};
vector<State> States;
vector<Bits> Two,Long,Decorated;
vector<vector<Bits>> Trans;
void setbit(Bits&b,int i){b[i/64]|=1ULL<<(i%64);}
bool bit(const Bits&b,int i){return (b[i/64]>>(i%64))&1;}
bool intersects(const Bits&a,const Bits&b){for(int w=0;w<W;w++)if(a[w]&b[w])return true;return false;}
bool subset(const Bits&a,const Bits&b){for(int w=0;w<W;w++)if(a[w]&~b[w])return false;return true;}
int card(const Bits&a){int n=0;for(auto x:a)n+=__builtin_popcountll(x);return n;}
bool adjacent(const State&s,const State&t){
    if(s.p>=0&&t.p>=0)return direct(Pts[s.p],Pts[t.p]);
    if(s.p>=0)return safe(Pts[s.p],{t.port,t.other});
    if(t.p>=0)return safe(Pts[t.p],{s.port,s.other});
    int a[3]={},b[3]={};a[s.port]++;a[s.other]++;b[t.port]++;b[t.other]++;
    return gcd3(a[0]-b[0],a[1]-b[1],a[2]-b[2])==1;
}
Bits accept(int target){
    Bits acc(W);for(int i=0;i<NS;i++)
        if(States[i].port==States[target].port&&adjacent(States[i],States[target]))setbit(acc,i);
    return acc;
}
Bits pre(int label,const Bits&a){
    Bits b(W);for(int i=0;i<NS;i++)if(intersects(Trans[label][i],a))setbit(b,i);return b;
}
Bits universal_pre(const Bits&a,int first=0){
    Bits b(W);for(int i=0;i<NS;i++){
        bool yes=true;for(int l=first;l<LL;l++)if(!intersects(Trans[l][i],a)){yes=false;break;}
        if(yes)setbit(b,i);
    }return b;
}
void prepare_paths(){
    for(int i=0;i<N;i++)for(int a=0;a<3;a++)States.push_back({i,a,-1});
    for(int a=0;a<3;a++)for(int z=0;z<3;z++)States.push_back({-1,z,a});
    NS=States.size();W=(NS+63)/64;assert(NS==855);
    Trans.assign(LL,vector<Bits>(NS,Bits(W)));
    // label 0: bare; labels 1+(l-1)*6+r: decorated with l=min(3,#branches),
    // actual degree residue r, including future bulk connector ports.
    vector<vector<array<array<bool,3>,3>>> portok(LL,vector<array<array<bool,3>,3>>(N));
    for(int i=0;i<N;i++){const auto p=Pts[i];
        for(int l=1;l<=3;l++){int lab=1+(l-1)*Q+p.r;auto leaf=branches(p,l);
            for(int a=0;a<3;a++)for(int z=0;z<3;z++){
                auto ports=add(p,loads(p,{a},1),loads(p,{z},1));
                portok[lab][i][a][z]=bool(add(p,ports,leaf)&(1ULL<<code(p.x,p.y)));}}}
    for(int i=0;i<NS;i++){auto s=States[i];int a=s.port;
        for(int z=0;z<3;z++){int j=3*N+3*a+z;if(adjacent(s,States[j]))setbit(Trans[0][i],j);}
        for(int j=0;j<3*N;j++){auto t=States[j];if(!adjacent(s,t))continue;
            for(int l=1;l<=3;l++){int lab=1+(l-1)*Q+Pts[t.p].r;
                if(portok[lab][t.p][a][t.port])setbit(Trans[lab][i],j);}}}
    Two.resize(3*N);Long.resize(3*N);Decorated.resize(3*N);
    long long nTwo=0,nLong=0,nD=0;
    for(int t=0;t<3*N;t++){
        Bits acc=accept(t);Decorated[t]=universal_pre(acc,1);
        // Every word of exactly two internal labels: intersect over all pairs.
        // Only inclusion-minimal second-label preimages are needed.
        vector<Bits> sets;
        for(int l=0;l<LL;l++){Bits z=pre(l,acc);bool skip=false;
            for(auto&v:sets)if(subset(v,z)){skip=true;break;}
            if(!skip){sets.erase(remove_if(sets.begin(),sets.end(),[&](const Bits&v){return subset(z,v);}),sets.end());sets.push_back(z);}}
        Bits r(W);
        for(int i=0;i<NS;i++){bool yes=true;
            for(int l=0;l<LL&&yes;l++)for(auto&v:sets)if(!intersects(Trans[l][i],v)){yes=false;break;}
            if(yes)setbit(r,i);}
        Two[t]=r;Long[t]=universal_pre(r);
        // Induction: each state in Two has a successor in Two for every label.
        assert(subset(Two[t],Long[t]));nTwo+=card(Two[t]);
        for(int i=0;i<3*N;i++){nD+=bit(Decorated[t],i);nLong+=bit(Long[t],i);}
    }
    assert(nTwo==481050&&nD==465912&&nLong==712344);
    // Every pair of profile bulk ports allows any decorated length >=4.
    for(int i=0;i<N;i++)for(int j=0;j<N;j++)assert(bit(Long[3*j+Pts[j].b],3*i+Pts[i].b));
    cout<<"PASS path automaton: 855 states, 19 labels, "<<nTwo<<" closed two-label pairs; "
        <<nD<<" decorated L2 pairs; "<<N*N<<" bulk-long pairs\n";
}
bool eligible(int i,int j,int a,int e){
    int u=3*i+a,v=3*j+e;
    return (bit(Two[v],u)||bit(Two[u],v))&&bit(Decorated[v],u)&&bit(Decorated[u],v);
}
// Child-owned bundle allocations. All older incidences have the older bulk.
vector<Mask> opt,need,leaf;
Mask& O(int i,int k,int l){return opt[((size_t)i*N+k)*L+l];}
Mask& V(int i,int k,int l,int r){return need[(((size_t)i*N+k)*L+l)*R+r];}
Mask& A(int k,int r){return leaf[k*R+r];}
void prepare_loads(){
    opt.resize((size_t)N*N*L);need.resize((size_t)N*N*L*R);leaf.resize(N*R);
    for(int k=0;k<N;k++)for(int r=0;r<R;r++)A(k,r)=branches(Pts[k],r);
    for(int i=0;i<N;i++)for(int k=0;k<N;k++){auto p=Pts[i],q=Pts[k];vector<int> good,elig;
        for(int z=0;z<3;z++){if(safe(p,{p.b,z})&&safe(q,{p.b,z}))good.push_back(z);if(eligible(i,k,p.b,z))elig.push_back(z);}
        for(int h=0;h<L;h++){auto[d,l,e]=labels[h];if(d&&!direct(p,q))continue;
            if(l==3&&find(good.begin(),good.end(),q.b)==good.end())continue;
            auto ol=loads(q,good,l),el=loads(q,elig,e);if(d)el=add(q,el,loads(q,{p.b},1));
            O(i,k,h)=add(q,el,ol);for(int r=0;r<R;r++)V(i,k,h,r)=complement(q,add(q,O(i,k,h),A(k,r)));}}
}
// Symmetric support relation generated by monotone deletion of impossible pairs.
vector<vector<int>> orbit;
vector<pair<int,int>> reps;
vector<int> C;
bool related(int i,int j){return C[orbit[i][j]];}
bool extension(int i,int j,long long&tests){
    vector<vector<int>> ks(Q);for(int k=0;k<N;k++)if(related(i,k)&&related(j,k))ks[Pts[k].r].push_back(k);
    for(int r=R-1;r>=0;r--)for(int l=L-1;l>=0;l--)for(int m=L-1;m>=0;m--)for(int par=0;par<Q;par++){
        bool found=false;tests++;for(int k:ks[par])if(O(i,k,l)&V(j,k,m,r)){found=true;break;}
        if(!found)return false;}
    return true;
}
void prepare_relation(){
    // Orbit pruning is just an acceleration. The final relation is checked on
    // EVERY ordered pair, not assumed correct by a symmetry argument.
    vector<array<int,3>> perms;array<int,3> perm={0,1,2};do{perms.push_back(perm);}while(next_permutation(perm.begin(),perm.end()));
    vector<vector<int>> maps(6,vector<int>(N));
    for(int a=0;a<6;a++)for(int i=0;i<N;i++){auto p=Pts[i];auto pi=perms[a];int b=pi[p.b],x=p.x,y=p.y;
        if(pi[(p.b+1)%3]!=(b+1)%3)swap(x,y);maps[a][i]=fullIndex[idx(b,x,y,p.r)];assert(maps[a][i]>=0);}
    orbit.assign(N,vector<int>(N,-1));
    for(int i=0;i<N;i++)for(int j=i;j<N;j++)if(orbit[i][j]<0){int h=reps.size();reps.push_back({i,j});
        for(int a=0;a<6;a++){int u=maps[a][i],v=maps[a][j];orbit[u][v]=orbit[v][u]=h;}}
    assert(reps.size()==6865);C.assign(reps.size(),1);
    while(true){auto D=C;int old=0,newc=0;long long tests=0;
        for(int o=0;o<(int)C.size();o++)if(C[o]){old++;auto[i,j]=reps[o];if(extension(i,j,tests))newc++;else D[o]=0;}
        cout<<"prune "<<old<<" -> "<<newc<<"\n";if(old==newc)break;C=move(D);}
    assert(accumulate(C.begin(),C.end(),0)==2232);
    long long tests=0,pairs=0;
    for(int i=0;i<N;i++)for(int j=0;j<N;j++)if(related(i,j)){pairs++;assert(extension(i,j,tests));}
    assert(tests==pairs*L*L*R*Q);
    cout<<"PASS full ordered closure: "<<pairs<<" pairs, "<<tests<<" extensions\n";
}
// Root: simultaneously allocate two endpoint marker loads for every piece.
vector<vector<vector<vector<int>>>> Root;
vector<vector<int>> byres;
int portload(const P&p,int a){return code(a==(p.b+1)%3,a==(p.b+2)%3);}
int pairadd(const P&p,const P&q,int z,int w){
    int a=z/K,b=z%K,c=w/K,d=w%K;
    int x=a/B+c/B,y=a%B+c%B,u=b/B+d/B,v=b%B+d%B;
    if(x>p.x||y>p.y||u>q.x||v>q.y)return -1;return code(x,y)*K+code(u,v);
}
vector<int> rootloads(const P&p,const P&q,const vector<int>& cols,int n){
    vector<int> cur{0};while(n--){vector<int> nx;for(int z:cur)for(int w:cols){int a=pairadd(p,q,z,w);if(a>=0)nx.push_back(a);}
        sort(nx.begin(),nx.end());nx.erase(unique(nx.begin(),nx.end()),nx.end());cur=move(nx);}return cur;
}
void prepare_roots(){
    byres.resize(Q);for(int i=0;i<N;i++)byres[Pts[i].r].push_back(i);
    Root.assign(N,vector<vector<vector<int>>>(N,vector<vector<int>>(L)));
    for(int i=0;i<N;i++)for(int j=0;j<N;j++)if(related(i,j)){auto p=Pts[i],q=Pts[j];vector<int> good,elig,dirs;bool bulkg=false;
        for(int a=0;a<3;a++)for(int b=0;b<3;b++){int v=portload(p,a)*K+portload(q,b);
            if(safe(p,{a,b})&&safe(q,{a,b})){good.push_back(v);bulkg|=(a==p.b&&b==q.b);}if(eligible(i,j,a,b))elig.push_back(v);}
        for(int a=0;a<3;a++)dirs.push_back(portload(p,a)*K+portload(q,a));
        for(int h=0;h<L;h++){auto[d,l,e]=labels[h];if(d&&!direct(p,q))continue;if(l==3&&!bulkg)continue;
            auto ls=rootloads(p,q,good,l),es=rootloads(p,q,elig,e),ds=rootloads(p,q,dirs,d);auto &rs=Root[i][j][h];
            for(int a:ls)for(int b:es){int t=pairadd(p,q,a,b);if(t<0)continue;for(int c:ds){int w=pairadd(p,q,t,c);if(w>=0)rs.push_back(w);}}
            sort(rs.begin(),rs.end());rs.erase(unique(rs.begin(),rs.end()),rs.end());}}
    int roots=0;
    for(int a=0;a<Q;a++)for(int b=0;b<Q;b++)for(int h=0;h<L;h++)for(int r=0;r<R;r++)for(int s=0;s<R;s++){
        bool found=false;for(int i:byres[a]){if(found)break;auto p=Pts[i];if(!A(i,r))continue;
            for(int j:byres[b]){auto q=Pts[j];if(!A(j,s)||!related(i,j))continue;
                for(int z:Root[i][j][h]){int u=z/K,v=z%K;
                    if((A(i,r)&(1ULL<<code(p.x-u/B,p.y-u%B)))&&(A(j,s)&(1ULL<<code(q.x-v/B,q.y-v%B)))){found=true;break;}}
                if(found)break;}}
        assert(found);roots++;}
    assert(roots==6336);cout<<"PASS "<<roots<<" exact root cases\n";
}
int main(){prepare_profiles();prepare_paths();prepare_loads();prepare_relation();prepare_roots();return 0;}
