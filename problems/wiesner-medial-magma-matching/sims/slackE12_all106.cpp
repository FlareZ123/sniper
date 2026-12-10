// Relaxation of high-star rank budgets; assumes all h>=6. No full table enumeration.
#include <bits/stdc++.h>
using namespace std;
#ifndef LIMIT
#define LIMIT 6
#endif
#ifndef HMIN
#define HMIN 8
#endif
constexpr int a=12, MAX=LIMIT, INF=1000;
int C(int x){return x*(x-1)/2;}
int epen(int w,bool x){return x?max(0,w):max(0,-w);}
// Cheapest rank assignment for a heavy column, with forced selections at r,t.
int heavy(int r,int t,int er,int et){int best=INF;for(int h=HMIN;h<=12;h++){int left=h-er-et;if(left<0)continue;int cost=r*er+(t<0?0:t*et);for(int i=0;i<a&&left;i++)if(i!=r&&i!=t){cost+=i;left--;}if(!left)best=min(best,cost-C(h));}return best;}
// Cheapest incident edges at prescribed high-row ranks. Nonincident edges free baseline.
int oneEdge(int r,int t,int k){if(k<0)return INF;vector<int>w;for(int j=0;j<a;j++)if(j!=r&&j!=t)w.push_back(r+j-6);if(k>(int)w.size())return INF;sort(w.begin(),w.end());int p=0;for(int j=0;j<(int)w.size();j++)p+=epen(w[j],j<k);return p;}
int aa(int r,int t,int k,int l,int x){if(t<0)return oneEdge(r,t,k);return oneEdge(r,t,k-x)+oneEdge(t,r,l-x)+epen(r+t-6,x);}
int diag(int r,int t,int d,int f){return epen(r-1,d)+(t<0?0:epen(t-1,f));}
struct Opt{int h,k,e,f,o,p,d,g,x,c;};
vector<Opt> opts[7][7];
int HP[a][a+1][2][2],ED[a][a+1][a+1],DG[a][a+1][2][2];
void genOpts(int s,int t){int hc=9-s,kc=t?9-t:0;vector<Opt>&out=opts[s][t];for(int h=0;h<=hc;h++)for(int k=0;k<=kc;k++)for(int e=0;e<=1;e++)for(int f=0;f<=!!t;f++)for(int o=0;o<=h-e;o++)for(int p=0;p<=k-f;p++)for(int d=0;d<=1&&d<=h-e-o;d++)for(int g=0;g<=!!t&&g<=k-f-p;g++)for(int x=0;x<=!!t&&x<=h-e-o-d&&x<=k-f-p-g;x++){
 int best=INF;for(int r=0;r<a;r++)for(int u=(t?0:-1);u<(t?a:0);u++){
  if(u==r|| (t&&((r<u&&h<k)||(r>u&&h>k))))continue;
  int ec=ED[r][u+1][h-e-o-d-x]+(t?ED[u][r+1][k-f-p-g-x]+epen(r+u-6,x):0);
  int c=HP[r][u+1][e][f]+o*max(0,r-(MAX==12?0:1))+p*max(0,u-(MAX==12?0:1))+DG[r][u+1][d][g]+ec;best=min(best,c);
 }
 if(best<=MAX)out.push_back({h,k,e,f,o,p,d,g,x,best});
 }
 cerr<<"opts "<<s<<' '<<t<<" = "<<out.size()<<endl;
}
struct Star{int s,t,d0,d1,e0,e1,o0,o1,ns,nd,x,c;auto key() const{return array<int,11>{s,t,d0,d1,e0,e1,o0,o1,ns,nd,x};}};
map<array<int,11>,int> starMap;
struct Slot{int r,u,c,typ,b;}; // typ 0 edge, 1 diag, 2 mixed; b=0 heavy, b>0 incoming
vector<Slot> slots;int cnt[a],cap[a],chosen[7][2],diag0,edge01,ns,nd,s0,s1;
void starLeaf(int c){for(int r=0;r<a;r++)if(cnt[r]>cap[r])return;
 int eo0=chosen[0][0],eo1=s1?chosen[0][1]:0,off0=0,off1=0;
 for(int b=1;b<=ns+nd;b++){off0+=chosen[b][0];if(s1)off1+=chosen[b][1];}
 // Rank 1 singleton cells and diagonal are zero-weight. Enumerate these additions.
 if(!s1){Star st{s0,s1,diag0,0,eo0,0,off0,0,ns,nd,0,c};auto key=st.key();auto [it,new_]=starMap.emplace(key,c);if(!new_)it->second=min(it->second,c);return;}
 int eligible=0;for(int b=1;b<=ns;b++)eligible+=!chosen[b][0];
 for(int d1=0;d1<=1;d1++)for(int extra=0;extra<=eligible;extra++)if(cnt[1]+d1+extra<=cap[1]){Star st{s0,s1,diag0,d1,eo0,eo1,off0,off1+extra,ns,nd,edge01,c};auto key=st.key();auto [it,new_]=starMap.emplace(key,c);if(!new_)it->second=min(it->second,c);}
}
void omit(int j,int c){if(j==(int)slots.size()){starLeaf(c);return;}omit(j+1,c);auto x=slots[j];if(c+x.c>MAX)return;cnt[x.r]--;if(x.u>=0)cnt[x.u]--;if(x.typ==1)diag0=0;if(x.r==0&&x.u==1)edge01=0;if(x.typ==2&&x.r<2)chosen[x.b][x.r]=0;omit(j+1,c+x.c);cnt[x.r]++;if(x.u>=0)cnt[x.u]++;if(x.typ==1)diag0=1;if(x.r==0&&x.u==1)edge01=1;if(x.typ==2&&x.r<2)chosen[x.b][x.r]=1;}
void star(int s,int t,int sn,int dn){s0=s;s1=t;ns=sn;nd=dn;fill(cap,cap+a,t?t:1);cap[0]=s;if(t){cap[1]=t;if(t>=4){fill(cap+2,cap+a,3);if(s==4)cap[2]=cap[3]=4;else if(t==4)cap[2]=4;}}
 slots.clear();fill(cnt,cnt+a,0);memset(chosen,0,sizeof(chosen));diag0=edge01=1;
 for(int r=0;r<a;r++)for(int u=r+1;u<a;u++)if(r+u<6)slots.push_back({r,u,6-r-u,0,0});slots.push_back({0,-1,1,1,0});
 for(int b=0;b<=ns+nd;b++){int q=b==0?HMIN:b<=ns?1:2;for(int r=0;r<q;r++){slots.push_back({r,-1,q-r,2,b});if(r<2)chosen[b][r]=1;}}
 for(auto&x:slots){cnt[x.r]++;if(x.u>=0)cnt[x.u]++;}omit(0,0);
}
// Search exactly the six nonstar color options under relaxed independent ranks.
// Sort the chosen option indices to exploit exchangeability of nonstar colors.
struct State{int h,k,ov,m,n,d,g,e,f,x;};
vector<Opt> *options;vector<int> chosenOpts;long long nodes;int s,t; array<int,11> outputKey; int cStar; long long solcount=0;
void emit(){++solcount; for(int x:outputKey)cout<<x<<' ';cout<<cStar;for(int j:chosenOpts){auto v=(*options)[j];for(int x:{v.h,v.k,v.e,v.f,v.o,v.p,v.d,v.g,v.x,v.c})cout<<' '<<x;}cout<<'\n';}
struct Key{int i,start,budget;State x;bool operator==(const Key&b)const{return i==b.i&&start==b.start&&budget==b.budget&&tie(x.h,x.k,x.ov,x.m,x.n,x.d,x.g,x.e,x.f,x.x)==tie(b.x.h,b.x.k,b.x.ov,b.x.m,b.x.n,b.x.d,b.x.g,b.x.e,b.x.f,b.x.x);}};
struct Hash{size_t operator()(const Key&k)const{size_t h=k.i*1000003ull+k.start;h=h*31+k.budget;for(int v:{k.x.h,k.x.k,k.x.ov,k.x.m,k.x.n,k.x.d,k.x.g,k.x.e,k.x.f,k.x.x})h=h*31+v;return h;}};
unordered_set<Key,Hash> seen;
bool dfs(int i,int start,int budget,State x){nodes++;if(i==6){bool pass=x.h==0&&x.k==0&&x.m==0&&x.n==0&&x.d==0&&x.g==0&&x.x==0;if(pass)emit();return pass;}int left=6-i;if(x.h>left*(9-s)||x.k>left*(t?9-t:0)||x.m>x.h||x.n>x.k||x.d>x.h||x.g>x.k)return false;
 Key ky{i,start,budget,x};if(seen.find(ky)!=seen.end())return false;
 bool any=false;for(int j=start;j<(int)options->size();j++){auto v=(*options)[j];if(v.c>budget||v.h>x.h||v.k>x.k||min(v.h,v.k)>x.ov||v.e+v.o>x.m||v.f+v.p>x.n||v.d>x.d||v.g>x.g||v.e>x.e||v.f>x.f||v.x>x.x)continue;
  chosenOpts.push_back(j);State y{x.h-v.h,x.k-v.k,x.ov-min(v.h,v.k),x.m-v.e-v.o,x.n-v.f-v.p,x.d-v.d,x.g-v.g,x.e-v.e,x.f-v.f,x.x-v.x};if(dfs(i+1,j,budget-v.c,y))any=true;chosenOpts.pop_back();}
 if(!any)seen.insert(ky);return any;
}
int main(){for(int r=0;r<a;r++)for(int u=-1;u<a;u++)if(r!=u){for(int e=0;e<=1;e++)for(int f=0;f<=1;f++){HP[r][u+1][e][f]=heavy(r,u,e,f);DG[r][u+1][e][f]=diag(r,u,e,f);}for(int k=0;k<=a;k++)ED[r][u+1][k]=oneEdge(r,u,k);}
 for(int s=1;s<=6;s++)for(int t=0;t<=s;t++)if(t!=1&&!(s==6&&t>=5)&&!(s==5&&t==6))for(int sn=0;sn<=6;sn++)for(int dn=0;sn+dn<=6&&dn<=12-MAX;dn++)star(s,t,sn,dn);
 set<pair<int,int>> pairs;for(auto &[key,c]:starMap)if(key[0]>=2&&key[1]>=2)pairs.insert({key[0],key[1]});for(auto [s,t]:pairs)genOpts(s,t);
 cerr<<"star options="<<starMap.size()<<endl;map<array<int,4>,int> counts;int residual=0;long long total=0;
 for(auto &[key,c]:starMap){auto [s_,t_,d0,d1,e0,e1,o0,o1,ns_,nd_,edge]=key;s=s_;t=t_;counts[{s,t,ns_,nd_}]++;
 if(s<2||t<2){cerr<<"LOW STAR survives s,t="<<s<<','<<t<<" C0="<<c<<endl;continue;}
 options=&opts[s][t];int b=MAX-c;
 chosenOpts.clear();seen.clear();nodes=0;outputKey=key;cStar=c;long long before=solcount;State x{19-s,t?19-t:0,t?9-t:0,7-e0-o0,t?7-e1-o1:0,1-d0,t?1-d1:0,6-o0,t?6-o1:0,t?1-edge:0};bool pass=dfs(0,0,b,x);total+=nodes;
 if(pass){residual++;cerr<<"KEY";for(int v:key)cerr<<' '<<v;cerr<<" c="<<c<<" multisets="<<solcount-before<<endl;}
 }
 cerr<<"residual="<<residual<<" dp nodes="<<total<<" multisets="<<solcount<<endl;
}
