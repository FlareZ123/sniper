#include <bits/stdc++.h>
using namespace std; using ll=long long; using Hist=array<uint8_t,8>;
int C2(int x){return x*(x-1)/2;}
struct Input{int n,m,M,H[8]{},ng,cl[8]{},N[8]{},budget,layer;};
struct BC{int deg,need;vector<Hist> full;vector<int> idx;};
struct AC{int cl,need,T[2]{};vector<Hist> h;};
struct Solver{
 Input r;int n,m,a,R,p0,ng,grp[8]{},g[8][8]{},nc;vector<Hist> mixed;vector<int> cost;vector<BC>B;vector<AC>A;vector<int> bn,an;vector<pair<int,int>> bs,as;int usedcost=0;ll nb=0,na=0,cap;bool limited=false;
 Solver(Input x,ll lim):r(x),n(x.n),m(x.m),a(n-m),R((n-1)/2),ng(x.ng),cap(lim){
  for(int z=0;z<m;++z)grp[z]=(r.H[0]>>z)&1;
  for(int j=0;j<ng;++j)for(int k=0;k<ng;++k)g[j][k]=(r.H[__builtin_ctz((unsigned)r.cl[j])]>>__builtin_ctz((unsigned)r.cl[k]))&1;
  // Every B row has exactly N[j] mixed cells in class j. Generate all mixed histograms.
  Hist h{};int rem[8]{};for(int j=0;j<ng;++j)rem[j]=r.N[j];int clof[8];fill(clof,clof+m,-1);for(int j=0;j<ng;++j)for(int z=0;z<m;++z)if(r.cl[j]>>z&1)clof[z]=j;
  auto gen=[&](auto&&self,int z)->void{if(z==m){for(int j=0;j<ng;++j)if(rem[j])return;int c=0;for(int z=0;z<m;++z)c+=C2(h[z]);if(c<=r.budget){mixed.push_back(h);cost.push_back(c);}return;}int j=clof[z];if(j<0){h[z]=0;self(self,z+1);return;}int low=0;if(!(r.cl[j]&~((1<<(z+1))-1)))low=rem[j];for(int c=low;c<=rem[j];++c){h[z]=c;rem[j]-=c;self(self,z+1);rem[j]+=c;}};gen(gen,0);
  int ds[9]{};for(int i=0;i<m;++i)++ds[__builtin_popcount((unsigned)r.H[i])];
  for(int d=0;d<=m;++d)if(ds[d]){BC c;c.deg=d;c.need=ds[d];for(int p=0;p<(int)mixed.size();++p){Hist f=mixed[p];f[0]+=m-d;f[1]+=d;bool ok=true;for(int z=0;z<=m;++z)if(ds[z]>(z==d)){if(min((int)f[0],m-z)+min((int)f[1],z)>R){ok=false;break;}}if(ok){c.full.push_back(f);c.idx.push_back(p);}}B.push_back(move(c));bn.push_back(ds[d]);}
  for(int j=0;j<ng;++j){AC c;c.cl=r.cl[j];c.need=r.N[j];for(int k=0;k<ng;++k)c.T[g[j][k]]+=r.N[k];
   auto genA=[&](auto&&self,int z,int rem)->void{if(z==m){if(rem)return;int all[2]{},in[2]{};for(int z=0;z<m;++z){all[grp[z]]+=h[z];if(c.cl>>z&1)in[grp[z]]+=h[z];}for(int q=0;q<2;++q)if(all[q]<c.T[q]||all[q]-c.T[q]>in[q])return;for(auto&b:B)if(min((int)h[0],m-b.deg)+min((int)h[1],b.deg)>R)return;c.h.push_back(h);return;}for(int k=z+1==m?rem:0;k<=rem;++k){h[z]=k;self(self,z+1,rem-k);}};genA(genA,0,n);A.push_back(move(c));an.push_back(r.N[j]);}
 }
 bool tick(bool b){if(b)++nb;else ++na;if(nb+na>cap){limited=true;return false;}return true;}
 int ov(const Hist&h,const Hist&f){int s=0;for(int z=0;z<m;++z)s+=min(h[z],f[z]);return s;}
 bool bOK(int i,int p,int j,int q){return ov(B[i].full[p],B[j].full[q])<=R;}
 bool baOK(int i,int p,int j,int q){auto &h=A[j].h[q],&f=B[i].full[p],&v=mixed[B[i].idx[p]];if(ov(h,f)>R)return false;for(int z=0;z<m;++z)if((A[j].cl>>z&1)&&h[z]&&v[z])return true;return false;}
 bool aOK(int i,int p,int j,int q){auto &h=A[i].h[p],&f=A[j].h[q];int s=0,t=0;for(int z=0;z<m;++z){int c=min(h[z],f[z]);s+=c;if(grp[z]==g[i][j])t+=c;}return s<=R&&t>0;}
 bool canon(int i,int p){auto &h=B[i].full[p];for(int j=0;j<ng;++j)for(int z=2;z<m;++z)if(r.cl[j]>>z&1)for(int w=z+1;w<m;++w)if((r.cl[j]>>w&1)&&grp[z]==grp[w]&&h[z]<h[w])return false;return true;}
 bool hall(int j,int p){auto &h=A[j].h[p];int mass[2]={-A[j].T[0],-A[j].T[1]};for(int z=0;z<m;++z)mass[grp[z]]+=h[z];int masks[8],b=0;for(auto [i,q]:bs){auto &v=mixed[B[i].idx[q]];int k=0;for(int z=0;z<m;++z)if((A[j].cl>>z&1)&&v[z]&&h[z])k|=1<<z;if(!k)return false;masks[b++]=k;}
  int U[256]{};for(int t=1;t<(1<<b);++t){int k=t&(t-1);int mask=U[t]=U[k]|masks[__builtin_ctz((unsigned)(t^k))];int c[2]{};while(mask){int z=__builtin_ctz((unsigned)mask);mask&=mask-1;c[grp[z]]+=h[z];}if(min(c[0],mass[0])+min(c[1],mass[1])<__builtin_popcount((unsigned)t))return false;}return true;
 }
 array<int,8> demand(){array<int,8>d{};for(auto [i,p]:bs)for(int z=0;z<m;++z)d[z]+=mixed[B[i].idx[p]][z];for(int z=2;z<m;++z)if(!(r.M>>z&1))d[z]=1;return d;}
 bool totals(const vector<vector<int>>&D,const array<int,8>&used){auto d=demand();for(int z=0;z<m;++z){int val=used[z];for(int j=0;j<ng;++j)if(an[j]&&((r.M>>z&1)?(A[j].cl>>z&1):true)){int hi=0;for(int p:D[j])hi=max(hi,(int)A[j].h[p][z]);val+=an[j]*hi;}if(val<d[z])return false;}return true;}
 void addA(array<int,8>&used,int j,int p){for(int z=0;z<m;++z)if((r.M>>z&1)?(A[j].cl>>z&1):true)used[z]+=A[j].h[p][z];}
 bool acolor(int j,const vector<int>&D,int need){if(need<=1)return !D.empty();vector<vector<int>>groups;for(int p:D){bool done=false;for(auto&gr:groups){bool b=true;for(int q:gr)if(aOK(j,p,j,q)){b=false;break;}if(b){gr.push_back(p);done=true;break;}}if(!done)groups.push_back({p});if((int)groups.size()>=need)return true;}return false;}
 bool aSearch(vector<vector<int>>D,int left,array<int,8>used){if(!totals(D,used))return false;if(!left)return true;if(!tick(false))return false;int i=-1;double best=1e100;for(int j=0;j<ng;++j)if(an[j]){if((int)D[j].size()<an[j])return false;double w=(double)D[j].size()/an[j];if(w<best)best=w,i=j;if(D[j].size()<2000&&!acolor(j,D[j],an[j]))return false;}
  while((int)D[i].size()>=an[i]){int p=D[i].back();D[i].pop_back();--an[i];auto E=D;bool good=true;for(int j=0;j<ng;++j)if(an[j]){auto&v=E[j];v.erase(remove_if(v.begin(),v.end(),[&](int q){return !aOK(i,p,j,q);}),v.end());if((int)v.size()<an[j]){good=false;break;}}if(good){auto u=used;addA(u,i,p);as.push_back({i,p});if(aSearch(move(E),left-1,u))return true;as.pop_back();}++an[i];if(limited)return false;}return false;
 }
 bool bSearch(vector<vector<int>>D,vector<vector<int>>E,int left){if(!tick(true))return false;if(!left){auto d=demand();for(int z=0;z<m;++z)if((r.M>>z&1)&&!d[z])return false;for(int j=0;j<ng;++j){auto&v=E[j];v.erase(remove_if(v.begin(),v.end(),[&](int p){return !hall(j,p);}),v.end());if((int)v.size()<an[j])return false;}return aSearch(move(E),a,{});}
  int i=-1,lb=0;double best=1e100;for(int j=0;j<(int)B.size();++j)if(bn[j]){if((int)D[j].size()<bn[j])return false;vector<int> c;for(int p:D[j])c.push_back(cost[B[j].idx[p]]);nth_element(c.begin(),c.begin()+bn[j]-1,c.end());for(int k=0;k<bn[j];++k)lb+=c[k];double w=(double)D[j].size()/bn[j];if(w<best)best=w,i=j;}if(lb+usedcost>r.budget)return false;
  bool root=bs.empty();auto anchor=D[i];while(root?!anchor.empty():(int)D[i].size()>=bn[i]){int p;if(root){p=anchor.back();anchor.pop_back();if(!canon(i,p))continue;}else{p=D[i].back();D[i].pop_back();}int c=cost[B[i].idx[p]];if(c+usedcost>r.budget)continue;--bn[i];usedcost+=c;bs.push_back({i,p});auto D1=D,E1=E;bool good=true;
   for(int j=0;j<(int)B.size();++j)if(bn[j]){auto&v=D1[j];v.erase(remove_if(v.begin(),v.end(),[&](int q){return !bOK(i,p,j,q);}),v.end());if((int)v.size()<bn[j]){good=false;break;}}
   if(good)for(int j=0;j<ng;++j){auto&v=E1[j];v.erase(remove_if(v.begin(),v.end(),[&](int q){return !baOK(i,p,j,q);}),v.end());if((int)v.size()<an[j]){good=false;break;}}
   if(good&&totals(E1,{})&&bSearch(move(D1),move(E1),left-1))return true;bs.pop_back();usedcost-=c;++bn[i];if(limited)return false;
  }return false;
 }
 bool run(){vector<vector<int>>D,E;for(auto&b:B){D.emplace_back(b.full.size());iota(D.back().begin(),D.back().end(),0);if((int)b.full.size()<b.need)return false;}for(auto&a:A){E.emplace_back(a.h.size());iota(E.back().begin(),E.back().end(),0);if((int)a.h.size()<a.need)return false;}return bSearch(move(D),move(E),m);}
};
int main(int argc,char**argv){string file=argv[1];ifstream in(file);ofstream out(file+".hist");ll cap=argc>2?stoll(argv[2]):1000000;Input r;int i=0,no=0,yes=0,lim=0;ll nodes=0;while(in>>r.n>>r.m>>r.M){for(int z=0;z<r.m;++z)in>>r.H[z];in>>r.ng;for(int j=0;j<r.ng;++j)in>>r.cl[j]>>r.N[j];in>>r.budget>>r.layer;++i;Solver s(r,cap);bool ok=s.run();nodes+=s.nb+s.na;if(ok)++yes;else if(s.limited)++lim;else ++no;cerr<<"profile "<<i<<' '<<(ok?"YES":s.limited?"LIMIT":"NO")<<' '<<s.nb<<' '<<s.na<<'\n';if(ok||s.limited){out<<(ok?"YES":"LIMIT")<<' '<<i<<' '<<r.n<<' '<<r.m<<' '<<r.M<<' ';for(int z=0;z<r.m;++z)out<<r.H[z]<<' ';out<<r.ng<<' ';for(int j=0;j<r.ng;++j)out<<r.cl[j]<<' '<<r.N[j]<<' ';out<<r.budget<<' '<<r.layer<<' '<<s.nb<<' '<<s.na<<'\n';out.flush();}}
 cerr<<"TOTAL "<<i<<" NO "<<no<<" YES "<<yes<<" LIMIT "<<lim<<" nodes "<<nodes<<'\n';}
