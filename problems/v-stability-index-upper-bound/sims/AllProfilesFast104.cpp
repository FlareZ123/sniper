// Exact all-power socle profiles for two mixed monomials, degree <= 8.
// C++17; packed variable-width lanes with one sentinel per lane.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <vector>
using namespace std;
using U=uint64_t;
const int D=8, N=2*D, INF=1000000;
using Pair=pair<int,int>;
struct State { int s,t,sz; array<int,N> a{}; };
struct Entry {U cap; int g,hit;};
struct Solver {
 int d,n,R,T,B; U mask=0; vector<Pair> uv; vector<State> H; vector<int> prof;
 array<int,N> r{},sh{},width{}; array<U,N> lm{}; array<Entry,D*D> ent{}; array<array<vector<int>,D>,N> drops,hits; uint64_t residues=0, eligible=0, envelopes=0, raynum=0, finnum=0;
 Solver(int d_,vector<Pair> p):d(d_),n(p.size()),uv(move(p)) {
   assert(d>=2&&d<=D&&n<=N); int off=0;
   for(int j=0;j<n;++j){int C=((d-1)*(uv[j].first+uv[j].second)+d-1)/d;int w=1;while((1<<w)<=C)++w;sh[j]=off;width[j]=w;lm[j]=(U(1)<<w)-1;mask|=U(1)<<(off+w);off+=w+1;}assert(off<=4*d&&off<64);
   vector<State> all;
   for(int s=0;s<d;++s)for(int t=0;t<d;++t){State h{s,t,s+t};for(int j=0;j<n;++j)h.a[j]=s*uv[j].first+t*uv[j].second;all.push_back(h);}
   for(auto &h:all){bool red=false;for(auto &g:all)if(g.sz<h.sz){bool ok=true;for(int j=0;j<n;++j)if(h.a[j]<g.a[j]||(h.a[j]-g.a[j])%d){ok=false;break;}if(ok){red=true;break;}}if(!red)H.push_back(h);}
   R=B=0; int a=0,b=0; for(auto &h:H){R=max(R,h.sz);a=max(a,h.s);b=max(b,h.t);}B=a+b;
   T=n+1;for(auto [u,v]:uv)T+=((d-1)*(u+v)+d-1)/d;
   prof.assign(T+2,INF);
   for(int h=0;h<(int)H.size();++h){int q=0;for(int i=0;i<n;++i){int x=H[h].a[i]+d-1,v=x/d;assert(v<=(int)lm[i]);ent[h].cap|=U(v)<<sh[i];q+=v;int rem=H[h].a[i]%d;hits[i][(rem+d-1)%d].push_back(h);if(rem)drops[i][rem].push_back(h);if(rem==1)ent[h].hit|=1<<i;}ent[h].g=H[h].sz-q;}
 }
 bool le(U a,U b)const{return (((b|mask)-a)&mask)==mask;}
 U mx(U a,U b)const{U c=0;for(int i=0;i<n;++i)c|=U(max(get(a,i),get(b,i)))<<sh[i];return c;}
 int sum(U a)const{int s=0;for(int i=0;i<n;++i)s+=get(a,i);return s;}
 int get(U a,int i)const{return (a>>sh[i])&lm[i];}
 bool blocked(U a,const vector<U>&bs)const{for(U b:bs)if(le(b,a))return true;return false;}
 void insert_min(vector<U>&v,U a)const{for(U b:v)if(le(b,a))return;v.erase(remove_if(v.begin(),v.end(),[&](U b){return le(a,b);}),v.end());v.push_back(a);}
 int max_box(U lo,U hi,const vector<U>&bs,int best)const{
   if(sum(hi)<=best)return best;
   for(U b:bs)if(le(b,hi)){
     int opt=0;for(int i=0;i<n;++i)if(get(b,i)>get(lo,i))opt|=1<<i;
     assert(opt);while(opt){int i=__builtin_ctz(unsigned(opt));opt&=opt-1;U next=(hi&~(lm[i]<<sh[i]))|(U(get(b,i)-1)<<sh[i]);best=max_box(lo,next,bs,best);}return best;
   }
   return sum(hi);
 }
 void register_env(U q,int gamma,int E,const vector<U>&bs){
   ++envelopes; int K=sum(q)+gamma+1;assert(K>=1&&K<=T);U hi=0;
   for(int i=0;i<n;++i){int top=INF;U others=~(lm[i]<<sh[i]);for(U b:bs)if(le(b&others,q&others))top=min(top,get(b,i)-1);if(top==INF){++raynum;for(int k=K;k<=T+1;++k)prof[k]=min(prof[k],E);return;}assert(top>=get(q,i)&&top<=(int)lm[i]);hi|=U(top)<<sh[i];}
   ++finnum;int M=max_box(q,hi,bs,sum(q));int end=M+gamma+1;assert(end<=T);for(int k=K;k<=end;++k)prof[k]=min(prof[k],E);
 }
 void evaluate(int rsum){
   ++residues;array<int,N+1> cov{};int m=H.size();
   for(int j=0;j<m;++j)if(ent[j].g>=0){assert(ent[j].g<=n);cov[ent[j].g]|=ent[j].hit;}
   int full=(1<<n)-1;
   for(int gamma=0;gamma<=n;++gamma)if(cov[gamma]==full){
     int E=rsum-d*(gamma+1)+1;if(E<0)continue; ++eligible;
     vector<U> bs;for(int j=0;j<m;++j)if(ent[j].g>gamma)insert_min(bs,ent[j].cap);
     array<vector<U>,N> requirements;
     bool good=true;
     for(int i=0;i<n;++i){for(int j=0;j<m;++j)if(ent[j].g==gamma&&(ent[j].hit>>i&1)){U c=ent[j].cap;if(get(c,i)>0)c-=U(1)<<sh[i];if(!blocked(c,bs))insert_min(requirements[i],c);}if(requirements[i].empty()){good=false;break;}}
     if(!good)continue;
     sort(requirements.begin(),requirements.begin()+n,[](auto &a,auto &b){return a.size()<b.size();});
     vector<U> e{0};
     for(int i=0;i<n;++i){vector<U> ne;for(U a:e)for(U b:requirements[i]){U c=mx(a,b);if(!blocked(c,bs))insert_min(ne,c);}e.swap(ne);if(e.empty())break;}
     for(U q:e)register_env(q,gamma,E,bs);
   }
 }
 void change(int i,int to){int from=r[i];if(from==to)return;int bit=1<<i;U unit=U(1)<<sh[i];
   for(int h:hits[i][from])ent[h].hit^=bit;
   for(int h:hits[i][to])ent[h].hit^=bit;
   if(from<to){for(int x=from+1;x<=to;++x)for(int h:drops[i][x]){ent[h].cap-=unit;++ent[h].g;}}
   else{for(int x=to+1;x<=from;++x)for(int h:drops[i][x]){ent[h].cap+=unit;--ent[h].g;}}
   r[i]=to;
 }
 void enumerate(int j=0,int s=0){if(j==n){evaluate(s);return;}int low=j&&uv[j]==uv[j-1]?r[j-1]:0;for(int x=low;x<d;++x){change(j,x);enumerate(j+1,s+x);}change(j,0);}
 int run(){enumerate();int v=T+1;assert(prof[v]<INF);while(v>1&&prof[v-1]==prof[T+1])--v;for(int k=1;k<=T+1;++k)assert(prof[k]<INF);return v;}
};
struct Stats{uint64_t ideals=0,res=0,eligible=0,env=0,rays=0,finite=0;int vmax=0,margin=-INF;map<int,int> indices;};
int minN=2,maxN=N;
void listideals(int d, int a,int b,int j,vector<Pair>&p,const vector<Pair>&pairs,Stats& st){
 if(a==0&&b==0){if((int)p.size()<minN||(int)p.size()>maxN)return;vector<Pair> sw;for(auto [u,v]:p)sw.emplace_back(v,u);sort(sw.begin(),sw.end());if(p>sw||(p==sw&&all_of(p.begin(),p.end(),[](auto x){return x.first==x.second;})))return;
   Solver s(d,p);int v=s.run();++st.ideals;st.res+=s.residues;st.eligible+=s.eligible;st.env+=s.envelopes;st.rays+=s.raynum;st.finite+=s.finnum;st.vmax=max(st.vmax,v);st.margin=max(st.margin,v-s.R);++st.indices[v];
   if(v>s.R){cout<<"COUNTER d="<<d<<" R="<<s.R<<" v="<<v<<" pair=";for(auto [u,w]:p)cout<<u<<","<<w<<";";cout<<" profile=";for(int k=1;k<=s.T+1;++k)cout<<s.prof[k]<<",";cout<<endl;}
   return;}
 for(int i=j;i<(int)pairs.size();++i){auto [u,v]=pairs[i];if(u<=a&&v<=b){p.push_back(pairs[i]);listideals(d,a-u,b-v,i,p,pairs,st);p.pop_back();}}
}
int main(int argc,char**argv){int lo=argc>1?atoi(argv[1]):2,hi=argc>2?atoi(argv[2]):6;if(argc>3)minN=atoi(argv[3]);if(argc>4)maxN=atoi(argv[4]);for(int d=lo;d<=hi;++d){vector<Pair> p,pairs;for(int u=0;u<d;++u)for(int v=0;v<d;++v)if(u||v)pairs.emplace_back(u,v);Stats st;listideals(d,d,d,0,p,pairs,st);cout<<"d="<<d<<" ideals="<<st.ideals<<" residues="<<st.res<<" eligible="<<st.eligible<<" envelopes="<<st.env<<" rays="<<st.rays<<" finite="<<st.finite<<" vmax="<<st.vmax<<" max(v-R)="<<st.margin<<" hist=";for(auto [v,c]:st.indices)cout<<v<<":"<<c<<",";cout<<endl;}}
