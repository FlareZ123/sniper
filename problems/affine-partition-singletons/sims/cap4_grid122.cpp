#include <bits/stdc++.h>
using namespace std;
using Mask=uint32_t;
int m(int x){x%=17;return x<0?x+17:x;}
int inv[17];
vector<Mask> sets(int k){vector<Mask> v;for(Mask s=0;s<(1u<<17);s++)if(__builtin_popcount(s)==k)v.push_back(s);return v;}
Mask act(Mask s,int a,int b){Mask t=0;while(s){int x=__builtin_ctz(s);s&=s-1;t|=1u<<m(a*x+b);}return t;}
vector<Mask> reps(int k){vector<Mask> v;for(auto s:sets(k)){bool ok=true;for(int a=1;a<17&&ok;a++)for(int b=0;b<17;b++)if(act(s,a,b)<s){ok=false;break;}if(ok)v.push_back(s);}return v;}
vector<int> unpack(Mask s){vector<int> v;while(s){v.push_back(__builtin_ctz(s));s&=s-1;}return v;}
struct V {Mask s;uint16_t l;};
int main(int argc,char**argv){for(int i=1;i<17;i++)for(int j=1;j<17;j++)if(i*j%17==1)inv[i]=j;
 auto X=reps(4),Y=reps(3),S=sets(3);cerr<<"x="<<X.size()<<" y="<<Y.size()<<"\n";int start=argc>1?atoi(argv[1]):0,end=argc>2?atoi(argv[2]):X.size();uint64_t cases=0,pairs=0,passed=0,by[16]={};
 for(int ix=start;ix<end;ix++){auto xs=unpack(X[ix]);int a=m((xs[2]-xs[0])*inv[m(xs[1]-xs[0])]),b=m((xs[3]-xs[0])*inv[m(xs[1]-xs[0])]);for(Mask s0:Y){auto y0=unpack(s0);for(Mask s1:S){auto y1=unpack(s1);int L[2][17]={};int l=0;for(int u:y0)for(int v:y1){L[0][m(u+a*(v-u))]|=1<<l;L[1][m(u+b*(v-u))]|=1<<l;l++;}
 vector<V>A,B;for(Mask s:S){auto t=unpack(s);int u=L[0][t[0]]|L[0][t[1]]|L[0][t[2]],v=L[1][t[0]]|L[1][t[1]]|L[1][t[2]];if(__builtin_popcount((unsigned)u)>=3)A.push_back({s,(uint16_t)u});if(__builtin_popcount((unsigned)v)>=3)B.push_back({s,(uint16_t)v});}
 cases++;Mask z=s0&s1;for(auto x:A)for(auto y:B){pairs++;int t=__builtin_popcount((unsigned)(x.l&y.l));if(t<3)continue;if(z&x.s&y.s)continue;int e=__builtin_popcount((z&(x.s|y.s))|((s0|s1)&x.s&y.s));int h=4+t+e;if(h<11)continue;passed++;by[h]++;cout<<h<<' '<<X[ix]<<' '<<s0<<' '<<s1<<' '<<x.s<<' '<<y.s<<'\n';}
 }}cerr<<"ix="<<ix<<" cases="<<cases<<" pairs="<<pairs<<" passed="<<passed<<"\n";}
 for(int k=11;k<=15;k++)cerr<<k<<" "<<by[k]<<"\n";
}
