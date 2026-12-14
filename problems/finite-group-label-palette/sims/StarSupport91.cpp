// Exact four-row support algebra and singleton-root-three-cut classification.
// C++20, assertions enabled. No numerical approximations or random sampling.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <vector>
using namespace std;
using R = array<int,4>;
using U = uint64_t;
constexpr U FULL = ~U(0);
const R G[4] = {{1,1,0,0},{1,0,1,0},{2,0,0,0},{1,1,1,1}};
const array<array<int,2>,6> ep = {{{0,1},{0,2},{0,3},{1,2},{1,3},{2,3}}};
R decoded[64]; int enc[256], neg[64], units[4], pairs[3]; U low[2][4], fm[12], base;
int ix(R x) { return x[0]+4*x[1]+16*x[2]+64*x[3]; }
int mass(R x) { return accumulate(x.begin(),x.end(),0); }
R add(R x,R y) { for(int i=0;i<4;i++) x[i]=(x[i]+y[i])&3; return x; }
R sub(R x,R y) { for(int i=0;i<4;i++) x[i]=(x[i]+4-y[i])&3; return x; }
int pop(U m) { return __builtin_popcountll(m); }
// Coordinates are Z4 x Z4 x Z2 x Z2. Adding a group element
// is a permutation of support bits, implemented by four rotations.
U shift(U a,int k) {
    int x=k&3,y=(k>>2)&3;
    if(x) a=((a&low[0][x])<<x)|((a&~low[0][x])>>(4-x));
    if(y) a=((a&low[1][y])<<(4*y))|((a&~low[1][y])>>(4*(4-y)));
    if(k&16) a=((a&0x0000ffff0000ffffULL)<<16)|((a&0xffff0000ffff0000ULL)>>16);
    if(k&32) a=(a<<32)|(a>>32);
    return a;
}
U canon(U a) { U b=a; for(U s=a;s;s&=s-1) b=min(b,shift(a,neg[__builtin_ctzll(s)])); return b; }
U conv(U a,U b) { U c=0; for(;b;b&=b-1){c|=shift(a,__builtin_ctzll(b));if(c==FULL)break;}return c; }
U group(R g,int p) {
    U a=0; R origin{}; bool first=true;
    for(int x=0;x<=g[0];x++) for(int y=0;y<=g[1];y++)
    for(int z=0;z<=g[2];z++) for(int w=0;w<=g[3];w++)
        if((x+y+z+w)%2==p) {
            R q{x,y,z,w}; if(first){origin=q;first=false;}
            int k=enc[ix(sub(q,origin))]; assert(k>=0); a|=U(1)<<k;
        }
    assert(a); return canon(a);
}
bool allowed(U a,bool large) {
    if(a==FULL) return false;
    for(int k:units) if(shift(a,k)==a) return false;
    if(large) { int n=0; for(int k:pairs)n+=shift(a,k)==a; if(n>=2)return false; }
    return true;
}
void init() {
    fill(enc,enc+256,-1);
    for(int k=0;k<64;k++) {
        int c[4]={k&3,(k>>2)&3,(k>>4)&1,k>>5}; R q{};
        for(int j=0;j<4;j++)for(int i=0;i<4;i++)q[i]=(q[i]+c[j]*G[j][i])&3;
        decoded[k]=q; assert(enc[ix(q)]==-1);
        enc[ix(q)]=enc[ix(add(q,{2,2,2,2}))]=k;
        neg[k]=((-c[0])&3)+4*((-c[1])&3)+16*c[2]+32*c[3];
    }
    for(int j=0;j<2;j++)for(int x=0;x<4;x++)for(int k=0;k<64;k++)
        if(((k>>(2*j))&3)+x<4)low[j][x]|=U(1)<<k;
    // All singleton additions independently checked in literal four-row coordinates.
    for(int x=0;x<64;x++)for(int y=0;y<64;y++)
        assert(shift(U(1)<<x,y)==(U(1)<<enc[ix(add(decoded[x],decoded[y]))]));
    for(int i=0;i<4;i++) { R x{}; x[i]=2; units[i]=enc[ix(x)]; if(i){x[0]=2;pairs[i-1]=enc[ix(x)];} }
    for(int j=0;j<6;j++) { R g{};g[ep[j][0]]=g[ep[j][1]]=1;for(int p=0;p<2;p++)fm[2*j+p]=group(g,p); }
    base=1;for(int j=0;j<3;j++)base=conv(base,fm[2*j]);base=canon(base);assert(pop(base)==8);
}
struct Factor { U m; R g; int p; };
vector<Factor> factors(int minmass) {
    vector<Factor> fs;
    for(int x=0;x<=2;x++)for(int y=0;y<=2;y++)for(int z=0;z<=2;z++)for(int w=0;w<=2;w++) {
        R g{x,y,z,w};if(mass(g)<minmass)continue;
        for(int p=0;p<2;p++){U a=group(g,p);if(a!=1)fs.push_back({a,g,p});}
    } return fs;
}
// All-order support closure, rejecting only states whose high stabilizer
// already forces a full response in the application. Geometric conditions
// are NOT needed for this upper bound. Self-loops are retained conceptually
// but do not enter the strict-growth longest-path calculation.
void bounds(int minmass) {
    auto fs=factors(minmass); using K=pair<U,bool>;map<K,int> seen;vector<K> q{{base,0}};seen[q[0]]=0;
    struct Edge{int dst;Factor f;};vector<vector<Edge>> ed;int loops=0;
    for(size_t i=0;i<q.size();i++) {
        auto [s,lg]=q[i];ed.push_back({});
        for(auto f:fs) {
            bool L=lg||mass(f.g)>=3;U t=canon(conv(s,f.m));if(!allowed(t,L))continue;
            K key{t,L};auto[it,ins]=seen.emplace(key,q.size());if(ins)q.push_back(key);
            ed[i].push_back({it->second,f});
            if(it->second==(int)i){assert(mass(f.g)==2);loops++;}
            else assert(pop(t)>pop(s));
        }
    }
    vector<int> ord(q.size());iota(ord.begin(),ord.end(),0);
    sort(ord.begin(),ord.end(),[&](int i,int j){return pop(q[i].first)<pop(q[j].first);});
    // Maximize each additive weight separately, without assuming joint attainability.
    vector<array<int,11>> mx(q.size());for(auto& x:mx)x.fill(-10000);mx[0].fill(0);
    for(int i:ord)for(auto e:ed[i]) {
        if(i==e.dst)continue;
        auto g=e.f.g;bool L=mass(g)>=3;
        array<int,11>w{1,L,L?mass(g):0,L?g[0]:0,L?g[1]:0,L?g[2]:0,L?g[3]:0,g[0],g[1],g[2],g[3]};
        for(int j=0;j<11;j++)mx[e.dst][j]=max(mx[e.dst][j],mx[i][j]+w[j]);
    }
    array<int,11>a{},b{};int nlarge=0;
    for(size_t i=0;i<q.size();i++){nlarge+=q[i].second;for(int j=0;j<11;j++){a[j]=max(a[j],mx[i][j]);if(q[i].second)b[j]=max(b[j],mx[i][j]);}}
    cout<<"closure minmass "<<minmass<<" states "<<q.size()<<" large "<<nlarge<<" self "<<loops<<"\n";
    for(int x:a)cout<<x<<",";
    cout<<" all\n";
    for(int x:b)cout<<x<<",";
    cout<<" large\n";
    assert(b[1]==4&&b[2]==12);for(int j=3;j<=6;j++)assert(b[j]==8);
    if(minmass==2){assert(q.size()==8049&&nlarge==6586&&loops==192);assert((b==array<int,11>{6,4,12,8,8,8,8,9,8,8,8}));}
    else assert(q.size()==1193&&loops==0);
}
// Singleton-only root three-cuts. For a real failed star all exterior
// coordinates <=2 and total mass <=12. A size-3 group MUST have one
// incidence to each leaf and none at the center. Pair multiplicities
// are capped at 4/5 according to parity, preserving all >=4 cut tests.
vector<R> types,gs;vector<int> ps;R deg;array<int,12> mul{};
long long nodes[13]{},ng=0,evenGroups=0,nvalid=0,nboundary=0,nreserve=0,nswitch=0;
int edgeIndex(int u,int v){if(u>v)swap(u,v);for(int j=0;j<6;j++)if(ep[j][0]==u&&ep[j][1]==v)return 2*j;assert(false);return -1;}
int cut(int s) {
    int c=0;for(int j=1;j<4;j++)c+=((s&1)^((s>>j)&1));
    for(int j=0;j<6;j++)if((s>>ep[j][0]&1)^(s>>ep[j][1]&1))c+=mul[2*j]+mul[2*j+1];
    for(R g:gs){int a=0;for(int j=0;j<4;j++)if(s>>j&1)a+=g[j];c+=min(a,mass(g)-a);}return c;
}
R activeUpper() {
    R act{3,1,1,1};for(int j=3;j<6;j++)if(mul[2*j]){act[ep[j][0]]++;act[ep[j][1]]++;}
    for(R g:gs)for(int j=1;j<4;j++)act[j]+=g[j];
    return act;
}
bool geo() {
    for(int j=0;j<4;j++)if(deg[j]<3||deg[j]%2==0)return false;
    for(int s=1;s<8;s++)if(cut(s)<(__builtin_popcount(s)==2?4:3))return false;
    auto a=activeUpper();return *min_element(a.begin(),a.end())>=3;
}
bool exactPairs(vector<pair<int,int>> p) {
    array<int,12>a{};for(auto [u,v]:p)a[edgeIndex(u,v)]++;return mul==a;
}
bool groupEq(vector<R> t) {sort(t.begin(),t.end());return gs==t;}
void structural() {
    ++nvalid;auto act=activeUpper();
    // Any possible higher-active-degree neighbor forces exactly A/B/C.
    if(*max_element(act.begin(),act.end())>3) {
        ++nboundary;int h=max_element(act.begin(),act.end())-act.begin();
        assert(act[h]==5&&deg[h]==5);for(int i=0;i<4;i++)if(i!=h)assert(act[i]==3&&deg[i]==3);
        vector<int>L;for(int i=1;i<4;i++)if(i!=h)L.push_back(i);int x=L[0],y=L[1];
        R common{};common[h]=2;common[x]=common[y]=1;
        R A{},B{};A[h]=A[x]=2;B[h]=B[y]=2;
        bool a=groupEq({A,B})&&ps==vector<int>{1,1}&&exactPairs({});
        bool b=groupEq({common})&&ps==vector<int>{1}&&exactPairs({{h,x},{h,y}});
        bool c=groupEq({common,common})&&ps==vector<int>{1,1}&&exactPairs({});
        assert(a||b||c);
    }
    // Center has an exterior reserve: all other marked roots are cubic,
    // and only the two listed geometries are possible.
    if(any_of(gs.begin(),gs.end(),[](R g){return g[0]>0;})) {
        ++nreserve;assert((deg==R{5,3,3,3}));assert((act==R{3,3,3,3}));
        bool ok=false;for(int a=1;a<4;a++) {
            vector<int>L;for(int i=1;i<4;i++)if(i!=a)L.push_back(i);int b=L[0],c=L[1];
            R X{},Y{};X[0]=Y[0]=1;X[a]=Y[a]=1;X[b]=2;Y[c]=2;
            bool I=groupEq({X,Y})&&ps==vector<int>{0,0}&&exactPairs({});
            R Z{2,1,1,1};Z[a]=0;
            bool II=groupEq({Z})&&ps==vector<int>{1}&&exactPairs({{a,b},{a,c}});
            ok|=I||II;
        }assert(ok);
    }
    // Outer diamond switch. With leaf i of full degree 5 joined to
    // cubic leaf j, no j-k edge, only the odd single-group diamond is left.
    if(deg[0]==3)for(int i=1;i<4;i++)for(int j=1;j<4;j++)if(i!=j&&deg[i]==5&&deg[j]==3) {
        int k=6-i-j, ij=edgeIndex(i,j), jk=edgeIndex(j,k);
        if(mul[ij]==1&&mul[ij+1]==0&&mul[jk]+mul[jk+1]==0) {
            ++nswitch;assert(deg[k]==3);R z{};z[i]=2;z[j]=z[k]=1;
            assert(groupEq({z})&&ps==vector<int>{1}&&exactPairs({{i,j},{i,k}}));
        }
    }
}
void edges(U m,int j) {
    nodes[j]++;if(j==12){if(geo())structural();return;}
    int a=ep[j/2][0],b=ep[j/2][1];U t=m;
    for(int k=0;k<=5;k++){mul[j]=k;deg[a]+=k;deg[b]+=k;edges(t,j+1);deg[a]-=k;deg[b]-=k;t=canon(conv(t,fm[j]));if(!allowed(t,true))break;}mul[j]=0;
}
void rec(U m,int rem,int start) {
    if(!gs.empty()){ng++;if(rem%2==0){evenGroups++;edges(m,0);}}
    for(int i=start;i<(int)types.size();i++){auto g=types[i];if(mass(g)>rem)continue;for(int p=0;p<2;p++){
        U t=canon(conv(m,group(g,p)));if(!allowed(t,true))continue;
        for(int j=0;j<4;j++)deg[j]+=g[j];
        gs.push_back(g);ps.push_back(p);rec(t,rem-mass(g),i);ps.pop_back();gs.pop_back();
        for(int j=0;j<4;j++)deg[j]-=g[j];
    }}
}
void singleton() {
    for(int x=0;x<=2;x++)for(int y=0;y<=2;y++)for(int z=0;z<=2;z++)for(int w=0;w<=2;w++){
        R g{x,y,z,w};if(mass(g)>=4||g==R{0,1,1,1})types.push_back(g);}
    deg={3,1,1,1};rec(base,12,0);
    cout<<"singleton group profiles "<<ng<<" even "<<evenGroups<<" pair nodes ";for(long long x:nodes)cout<<x<<",";
    cout<<"\nvalid "<<nvalid<<" boundary "<<nboundary<<" reserve "<<nreserve<<" switch "<<nswitch<<"\n";
    assert(ng==314&&evenGroups==214&&nodes[12]==7657&&nvalid==70&&nboundary==9&&nreserve==6&&nswitch==6);
}
int main(){init();bounds(2);bounds(3);singleton();cout<<"PASS\n";}
