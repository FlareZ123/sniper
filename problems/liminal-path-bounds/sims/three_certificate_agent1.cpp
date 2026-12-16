// Exhaustive local certificate checker and constructive k=3 strategy.
// g++ -O3 -std=c++17 three_certificate_agent1.cpp -o check && ./check 18
// A state is a multiset of unburned gaps, with endpoint/internal types.
// A bit vector records revealed vertices, in order from a burned boundary.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <random>
#include <vector>
using namespace std;
struct Gap{bool end; int l; vector<int> A;};
using State=vector<Gap>;
struct Pos{int i,j;}; // position j in 1..l, endpoint gaps counted from fire
int E(const State&s){int e=0;for(auto&g:s)e+=g.end;return e;}
int P(const State&s){int p=0;for(auto&g:s)p+=g.end?g.l:max(0,g.l-2);return p;}
int W(const State&s){int w=0;for(auto&g:s)w+=g.l;return w;}
int z(const State&s){int v=0;for(auto&g:s)for(int j:g.A)v+=j>=2&&(g.end||j<g.l);return v;}
State spread(const State&s){State t;for(auto&g:s){int l=g.l-(g.end?1:2);if(l<=0)continue;Gap h{g.end,l,{}};for(int j:g.A)if(j>=2&&(g.end||j<g.l))h.A.push_back(j-1);t.push_back(move(h));}return t;}
vector<Pos> positions(const State&s){vector<Pos>v;for(int i=0;i<(int)s.size();i++)for(int j=1;j<=s[i].l;j++)v.push_back({i,j});return v;}
State ignite(const State&s,const vector<Pos>&S,Pos x){State t=s;for(auto&g:t)g.A.clear();for(auto y:S)if(y.i!=x.i||y.j!=x.j)t[y.i].A.push_back(y.j);Gap old=t[x.i];t.erase(t.begin()+x.i);int l=x.j-1,r=old.l-x.j;Gap left{false,l,{}},right{old.end,r,{}};for(int y:old.A){if(y<x.j)left.A.push_back(y);else right.A.push_back(y-x.j);}if(l)t.push_back(move(left));if(r)t.push_back(move(right));return t;}
// Finishing certificate, from the mutually inductive classes in the manuscript.
int cert(const State&s){if(s.empty())return 0;int p=P(s),e=E(s),a=z(s);if(p-e<=1)return 1;int v=(p+2)/4+1;
    if(p%4==2&&(e==2||(e>=1&&a>=1)))v=min(v,p/4+1);
    vector<const Gap*>ends,inside;for(auto&g:s){if(g.end)ends.push_back(&g);else if(g.l>=3)inside.push_back(&g);}
    if(e==2&&a>=1&&p%4==3){
        bool exc=p==11&&inside.empty()&&min(ends[0]->l,ends[1]->l)==4&&max(ends[0]->l,ends[1]->l)==7;
        bool outside=false;if(exc)for(auto g:ends)if(g->l==7)for(int j:g->A)outside|=j>=3;
        if(!exc||outside)v=min(v,p/4+1);
    }
    if(e==2&&p%4==0&&p>=12&&inside.empty())for(auto g:ends)if(g->l==3&&g->A.size()==3)v=min(v,p/4); // R0
    if(e==1&&p%4==3&&p>=7&&ends[0]->l==2&&inside.size()==1&&inside[0]->l==p&&a>=2)v=min(v,p/4+1); // R3
    return v;
}
void print(const State&s){for(auto&g:s){cerr<<(g.end?'E':'I')<<g.l<<"[";for(int a:g.A)cerr<<a<<",";cerr<<"] ";}cerr<<" P="<<P(s)<<" z="<<z(s)<<" cert="<<cert(s)<<endl;}
bool best(const State&s,const vector<Pos>&S,int limit,State*child=nullptr){for(Pos x:S){State t=ignite(s,S,x);if(cert(t)<=limit){if(child)*child=move(t);return true;}}return false;}
uint64_t cases=0,geoms=0;
// Test all minimum-size menus of each applicable class. Extra reveals cannot
// hurt any certificate predicate, so this also tests larger menus.
void menus(const State&s,int need,int limit,int mode){State t=spread(s);auto v=positions(t);int w=v.size();if(w==0){assert(limit>=0);return;}int take=min(need,w);vector<Pos>S;auto visit=[&](){
    if(mode==1){ // exceptional P=11 class: old long-side witness outside bad menu
        bool outside=false;for(auto x:S)outside|=t[x.i].end&&t[x.i].l==6&&x.j>=2;if(!outside)return;
    }else if(mode==2){ // R0: short tail completely revealed; >=3 choices on long tail
        int shortc=0,longc=0;for(auto x:S)if(t[x.i].l==2)shortc++;else longc++;if(shortc!=2||longc<3)return;
    }
    cases++;if(!best(t,S,limit)){print(s);cerr<<"mode="<<mode<<" need="<<need<<" limit="<<limit<<" menu:";for(auto x:S)cerr<<" "<<x.i<<":"<<x.j;cerr<<endl;abort();}
};auto dfs=[&](auto&&self,int start,int rem)->void{if(!rem){visit();return;}for(int i=start;i<=w-rem;i++){S.push_back(v[i]);self(self,i+1,rem-1);S.pop_back();}};dfs(dfs,0,take);}
void checkgeom(const State&s){geoms++;int p=P(s),e=E(s),w=p-e;if(!w||w==1)return;int gen=(p+2)/4+1;menus(s,3,gen-1,0);
    if(p%4==2&&p>=6){if(e==2)menus(s,3,p/4,0);else if(e==1)menus(s,4,p/4,0);}
    vector<int>ends,inside;for(auto&g:s)(g.end?ends:inside).push_back(g.l);sort(ends.begin(),ends.end());
    if(p%4==3&&p>=7&&e==2){bool exc=p==11&&inside.empty()&&ends==vector<int>{4,7};menus(s,4,p/4,exc?1:0);}
    if(p%4==0&&p>=12&&e==2&&inside.empty()&&ends[0]==3)menus(s,5,p/4-1,2);
    if(p%4==3&&p>=7&&e==1&&ends[0]==2&&inside==vector<int>{p})menus(s,5,p/4,0);
}
void enumgeoms(int maxP){for(int p=0;p<=maxP;p++)for(int e0=0;e0<=p;e0++)for(int e1=e0;e0+e1<=p;e1++){
    State s;if(e0)s.push_back({true,e0,{}});if(e1)s.push_back({true,e1,{}});
    auto rec=[&](auto&&self,int rem,int lo)->void{if(!rem){checkgeom(s);return;}for(int a=lo;a<=rem;a++){s.push_back({false,a+2,{}});self(self,rem-a,a);s.pop_back();}};rec(rec,p-e0-e1,1);
}}
State initial(int n,int x,const vector<int>&S){State s;Gap left{true,x-1,{}},right{true,n-x,{}};for(int y:S)if(y<x)left.A.push_back(x-y);else if(y>x)right.A.push_back(y-x);if(left.l)s.push_back(move(left));if(right.l)s.push_back(move(right));return s;}
State first(int n,const vector<int>&S){for(int x:S){auto t=initial(n,x,S);if(cert(t)<=(n+3)/4)return t;}cerr<<"first failed n="<<n<<" S=";for(int x:S)cerr<<x<<",";cerr<<endl;abort();}
int main(int argc,char**argv){int N=argc>1?atoi(argv[1]):18;enumgeoms(N);cout<<"Local all geometries P<="<<N<<": "<<geoms<<" geometries, "<<cases<<" minimal menus PASS"<<endl;
    uint64_t triples=0;for(int n=3;n<=100;n++)for(int i=1;i<=n;i++)for(int j=i+1;j<=n;j++)for(int k=j+1;k<=n;k++){first(n,{i,j,k});triples++;}cout<<triples<<" initial triples through n=100 PASS"<<endl;
    mt19937 rng(17011);int plays=0;for(int n:{3,4,5,7,8,11,12,16,24,41,100,201,500,1000,2000})for(int rep=0;rep<100;rep++){
        vector<int>v(n);iota(v.begin(),v.end(),1);shuffle(v.begin(),v.end(),rng);State s=first(n,{v[0],v[1],v[2]});int t=1;
        while(!s.empty()){int bound=cert(s);State p=spread(s);t++;if(p.empty())break;vector<Pos>fresh,S;for(auto x:positions(p)){auto&a=p[x.i].A;if(find(a.begin(),a.end(),x.j)!=a.end())S.push_back(x);else fresh.push_back(x);}
            shuffle(fresh.begin(),fresh.end(),rng);for(int j=0;j<min(3,(int)fresh.size());j++)S.push_back(fresh[j]);State child;assert(best(p,S,bound-1,&child));s=move(child);}
        assert(t<=(n+3)/4+1);plays++;
    }cout<<plays<<" complete random legal games PASS"<<endl;
}
