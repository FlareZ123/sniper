// Exact signed time-profile obstruction for six low times, five clean directions.
#include <bits/stdc++.h>
using namespace std;using U=uint32_t;using W=uint64_t;using V=vector<int>;using Pt=pair<int,int>;using T=array<int,3>;
constexpr U ALL=(1u<<17)-1;int m(int x){x%=17;return x<0?x+17:x;}int pw[17][16],iv[17];U rot(U u,int a){a=m(a);return ((u<<a)|(u>>(17-a)))&ALL;}
struct Cap{U a=ALL,b=0,c=0;void add(int t){U bit=1u<<t;if(b&bit)c|=bit;else b|=bit;}void take(int t){U bit=1u<<t;assert(a&bit);if(c&bit)c^=bit;else if(b&bit)b^=bit;else a^=bit;}};
vector<V> cases(){vector<array<int,18>> perms;for(int a=0;a<17;a++)for(int b=0;b<17;b++)for(int c=0;c<17;c++)for(int d=0;d<17;d++)if(m(a*d-b*c)&&(a?a:b?b:c?c:d)==1){array<int,18> v;for(int x=0;x<18;x++){int u=x==17?a:m(a*x+b),w=x==17?c:m(c*x+d);v[x]=w?m(u*iv[w]):17;}perms.push_back(v);}assert(perms.size()==4896);set<U> rem;for(U u=0;u<(1u<<18);u++)if(__builtin_popcount(u)==5)rem.insert(u);vector<V> out;while(!rem.empty()){U z=*rem.begin(),rep=1u<<18;V dirs;for(int x=0;x<18;x++)if(z&(1u<<x))dirs.push_back(x);for(auto &v:perms){U w=0;for(int x:dirs)w|=1u<<v[x];rem.erase(w);if((w&3)==3&&(w&(1u<<17)))rep=min(rep,w);}assert(rep<(1u<<18));dirs.clear();for(int x=0;x<18;x++)if(rep&(1u<<x))dirs.push_back(x);out.push_back(dirs);}assert(out.size()==4);return out;}
struct Shape{T a,b;};
struct Search{V d;T eval;int ex,ey,mode;array<int,17> need;array<U,17> allowed;vector<Pt> pts;W nodes=0,sols=0;vector<Shape> shapes;
Search(V ds,T e0,int e):d(ds),eval(e0),mode(e){assert(d.back()==17);d.pop_back();ex=e==17||e==18||e<0?0:1;ey=e==17?1:e==18||e<0?0:e;need.fill(1);allowed.fill(ALL);need[0]++;allowed[0]&=~1u;if(e>=0){need[ex]++;allowed[ex]&=~(1u<<ey);}}
int comb(int n,int k){if(n<k)return 0;return k==1?n:k==2?n*(n-1)/2:n*(n-1)*(n-2)/6;}
void rec(U rows,array<Cap,4> cap){++nodes;if(!rows){for(auto c:cap)assert(!(c.a|c.b|c.c));++sols;assert(pts.size()==(mode<0?18u:19u));for(int e=1;e<=5;e++)for(int j=0;j<=e;j++){int s=mode<0?0:-pw[ex][j]*pw[ey][e-j];for(auto [x,y]:pts)s+=pw[x][j]*pw[y][e-j];if(m(s))return;}
 Shape S{};for(int j=0;j<3;j++){int l=eval[j];for(auto [x,y]:pts){int z=m(y-l*x);S.a[j]=m(S.a[j]+pw[z][6]);S.b[j]=m(S.b[j]+pw[z][7]);}if(mode>=0){int z=m(ey-l*ex);S.a[j]=m(S.a[j]-pw[z][6]);S.b[j]=m(S.b[j]-pw[z][7]);}}assert(S.a[0]||S.a[1]);shapes.push_back(S);return;}
 int best=10000,xbest=-1;U mb=0;for(U u=rows;u;u&=u-1){int x=__builtin_ctz(u);U c=allowed[x];for(int j=0;j<4;j++)c&=rot(cap[j].a,d[j]*x);int k=comb(__builtin_popcount(c),need[x]);if(k<best){best=k;xbest=x;mb=c;if(k<=1)break;}}if(!best)return;rows^=1u<<xbest;
 int k=need[xbest];for(U a=mb;a;a&=a-1){int y=__builtin_ctz(a);auto c=cap;for(int j=0;j<4;j++)c[j].take(m(y-d[j]*xbest));pts.emplace_back(xbest,y);if(k==1)rec(rows,c);else for(U b=a&(a-1);b;b&=b-1){int z=__builtin_ctz(b);auto cc=c;for(int j=0;j<4;j++)cc[j].take(m(z-d[j]*xbest));pts.emplace_back(xbest,z);if(k==2)rec(rows,cc);else for(U u=b&(b-1);u;u&=u-1){int w=__builtin_ctz(u);auto ccc=cc;for(int j=0;j<4;j++)ccc[j].take(m(w-d[j]*xbest));pts.emplace_back(xbest,w);rec(rows,ccc);pts.pop_back();}pts.pop_back();}pts.pop_back();}}
void run(){array<Cap,4> c;for(int j=0;j<4;j++){c[j].add(0);if(mode>=0)c[j].add(m(ey-d[j]*ex));}rec(ALL,c);}
};
int enc(T a){return 289*a[0]+17*a[1]+a[2];}T dec(int x){return {x/289,x/17%17,x%17};}int lead(T a){return 17*a[0]+a[1];}T scale(T a,int c){for(int&x:a)x=m(x*c);return a;}
vector<U> lowsets(){set<U> rem;for(U u=0;u<=ALL;u++)if(__builtin_popcount(u)==6)rem.insert(u);vector<U> out;while(!rem.empty()){U z=*rem.begin();out.push_back(z);for(int a=1;a<17;a++)for(int b=0;b<17;b++){U w=0;for(U u=z;u;u&=u-1)w|=1u<<m(a*__builtin_ctz(u)+b);rem.erase(w);}}assert(out.size()==49);return out;}
int main(int argc,char**argv){for(int a=0;a<17;a++){pw[a][0]=1;for(int e=1;e<16;e++)pw[a][e]=m(a*pw[a][e-1]);for(int b=1;b<17;b++)if(m(a*b)==1)iv[a]=b;}auto cs=cases();auto zs=lowsets();
 int lo=argc>1?atoi(argv[1]):0,hi=argc>2?atoi(argv[2]):4;
 for(int ci=lo;ci<hi;ci++){V D=cs[ci];T eval{};int j=0;for(int a=0;a<17&&j<3;a++)if(find(D.begin(),D.end(),a)==D.end())eval[j++]=a;
  vector<Shape> one;array<vector<Shape>,289> two;W nodes=0,sols=0,kept=0;
  for(int e=-1;e<=18;e++){Search s(D,eval,e);s.run();nodes+=s.nodes;sols+=s.sols;kept+=s.shapes.size();if(e<0){one=s.shapes;continue;}for(int c=1;c<17;c++){int x=m(s.ex*c),y=m(s.ey*c);for(auto h:s.shapes)two[17*x+y].push_back({scale(h.a,pw[c][6]),scale(h.b,pw[c][7])});}}
  // Allow either one negative (at 0 or Delta) or two (at 0 and Delta).
  vector<array<vector<int>,289>> opts(289);vector<vector<int>> keys(289);
  for(int delta=0;delta<289;delta++){int x=delta/17,y=delta%17;auto& o=opts[delta];auto add=[&](Shape h){o[lead(h.a)].push_back(enc(h.b));};for(auto h:two[delta])add(h);for(auto h:one){add(h);for(int k=0;k<3;k++)h.b[k]=m(h.b[k]+7*m(y-eval[k]*x)*h.a[k]);add(h);}for(int k=1;k<289;k++)if(!o[k].empty()){auto&v=o[k];sort(v.begin(),v.end());v.erase(unique(v.begin(),v.end()),v.end());keys[delta].push_back(k);}}
  cout<<"MASK "<<ci<<" dirs";for(int x:D)cout<<" "<<x;cout<<" eval "<<eval[0]<<","<<eval[1]<<","<<eval[2]<<" search nodes "<<nodes<<" sols "<<sols<<" index6 normalized "<<kept<<" one "<<one.size()<<endl;
  W paths=0,leading=0,profiles=0,anchors=0;vector<array<int,4>> trajectories;
  for(int a=0;a<17;a++)for(int b=0;b<17;b++)for(int c=0;c<17;c++)for(int d=0;d<17;d++){int f=a?a:b?b:c?c:d;if(f==1)trajectories.push_back({a,b,c,d});}assert(trajectories.size()==5220);
  for(U z:zs){V times;int R[17],ir[17];for(int t=0;t<17;t++){R[t]=1;for(U u=z;u;u&=u-1)R[t]=m(R[t]*(t-__builtin_ctz(u)));ir[t]=iv[R[t]];if(R[t])times.push_back(t);}assert(times.size()==11);
   for(auto [a,b,c,d]:trajectories){int del[17];bool ok=true;for(int t=0;t<17;t++){del[t]=17*m(a+b*t)+m(c+d*t);if(!R[t]&&!del[t])ok=false;}if(!ok)continue;paths++;
    int t0=*min_element(times.begin(),times.end(),[&](int t,int u){return keys[del[t]].size()<keys[del[u]].size();});
    for(int key:keys[del[t0]]){int ca=m((key/17)*ir[t0]),cb=m((key%17)*ir[t0]);auto at=[&](int t)->const vector<int>&{return opts[del[t]][17*m(ca*R[t])+m(cb*R[t])];};bool pass=true;for(int t:times)if(at(t).empty()){pass=false;break;}if(!pass)continue;leading++;
     V ord=times;sort(ord.begin(),ord.end(),[&](int t,int u){return at(t).size()<at(u).size();});int u=ord[0],v=ord[1],den=iv[m(v-u)];
     for(int au:at(u))for(int av:at(v)){anchors++;T U0=scale(dec(au),ir[u]),V0=scale(dec(av),ir[v]);bool good=true;for(int t:ord){T w{};for(int j=0;j<3;j++)w[j]=m(R[t]*m(U0[j]+m(V0[j]-U0[j])*m(t-u)*den));const auto& choices=at(t);if(!binary_search(choices.begin(),choices.end(),enc(w))){good=false;break;}}if(good)profiles++;}
    }
   }
  }
  cout<<"RESULT "<<ci<<" paths "<<paths<<" leading "<<leading<<" anchors "<<anchors<<" profiles "<<profiles<<endl;assert(!profiles);
 }
}
