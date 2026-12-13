#include "ActualDP125Core80.hpp"
#include <memory>
#include <functional>
#include <set>
#include <map>
#include <sstream>
#include <unordered_set>
struct Bits {array<uint64_t,32> a{};bool get(int x)const{return (a[x/64]>>(x%64))&1;}void put(int x){a[x/64]|=1ULL<<(x%64);}int count(int w)const{int n=0;for(int i=0;i<w;++i)n+=__builtin_popcountll(a[i]);return n;}void join(const Bits&x,int w){for(int i=0;i<w;++i)a[i]|=x.a[i];}bool eq(const Bits&x,int w)const{for(int i=0;i<w;++i)if(a[i]!=x.a[i])return false;return true;}};
struct Dir{int x,nx,xx,nxx,ord,conf;bool pair;vector<int> sub;};
struct Group{
 int M=1,W,t=0;bool cyc;vector<int> mod,base,neg,ord;vector<map<int,vector<int>>> unitMin;vector<vector<uint16_t>> add;vector<int> primeShift;vector<Dir> dirs;vector<int> cap,sz;vector<Bits> groups;vector<vector<int>> coset;vector<int> evenGroups;vector<int> index;
 Group(vector<int>d,const Row&R):mod(move(d)){for(int x:mod){base.push_back(M);M*=x;}assert(M==R.M&&M<=2048);W=(M+63)/64;cyc=mod.size()==1;add.resize(M,vector<uint16_t>(M));neg.resize(M);ord.resize(M);for(int x=0;x<M;++x){int o=1;for(int i=0;i<(int)mod.size();++i)o=lcm(o,mod[i]/gcd(mod[i],x/base[i]%mod[i]));ord[x]=o;if(o==2)t=x;if(prime(o))primeShift.push_back(x);for(int y=0;y<M;++y){int z=0;for(int i=0;i<(int)mod.size();++i)z+=(x/base[i]+y/base[i])%mod[i]*base[i];add[x][y]=z;if(z==0)neg[x]=y;}}assert(t);
 // Coordinate-unit automorphisms, with arbitrary subsets of coordinates fixed.
 for(int n:mod){map<int,vector<int>> tab;for(int g=1;g<=n;++g)if(n%g==0){vector<int> v(n);iota(v.begin(),v.end(),0);for(int u=1;u<n;++u)if(gcd(u,n)==1&&(u-1)%(n/g)==0)for(int a=0;a<n;++a)v[a]=min(v[a],u*a%n);tab.emplace(g,move(v));}unitMin.push_back(move(tab));}
 // One generator per subgroup of prime order is sufficient for period tests.
 vector<int> ps;vector<bool> vis(M,false);for(int x:primeShift)if(!vis[x]){ps.push_back(x);for(int y=x;y;y=add[y][x])vis[y]=true;}primeShift.swap(ps);
 index.assign(M,-1);for(int x=1;x<M;++x)if(x<neg[x]){int k=dirs.size();index[x]=index[neg[x]]=k;int xx=add[x][x];dirs.push_back({x,neg[x],xx,neg[xx],ord[x],-1,xx!=t,{}});}for(auto&x:dirs){x.conf=index[add[x.x][t]];assert(x.conf>=0);}
 // Enumerate all nontrivial proper subgroups (cyclic divisors or closure BFS).
 if(cyc){for(auto&d:R.D){Bits b;for(int j=0;j<M;j+=M/d.h)b.put(j);groups.push_back(b);cap.push_back(d.amax);}}
 else{set<array<uint64_t,32>> seen;Bits b;b.put(0);seen.insert(b.a);vector<Bits> Q{b};for(size_t i=0;i<Q.size();++i){Bits H=Q[i];int h=H.count(W);if(h>1&&h<M){auto it=find_if(R.D.begin(),R.D.end(),[&](const Div&d){return d.h==h;});assert(it!=R.D.end());groups.push_back(H);cap.push_back(it->amax);}for(int x=1;x<M;++x)if(!H.get(x)){Bits K=H;for(int y=x;y&&!H.get(y);y=add[y][x])K.join(shift(H,y),W);if(seen.insert(K.a).second)Q.push_back(K);}}}
 for(auto &h:groups){sz.push_back(h.count(W));} for(int j=0;j<(int)groups.size();++j){if(sz[j]%2)continue;evenGroups.push_back(j);vector<int> c(M,-1);int k=0;for(int x=0;x<M;++x)if(c[x]<0){for(int y=0;y<M;++y)if(groups[j].get(y))c[add[x][y]]=k;++k;}assert(k==M/sz[j]);coset.push_back(move(c));}for(int i=0;i<(int)dirs.size();++i)for(int j=0;j<(int)groups.size();++j)if(groups[j].get(dirs[i].x))dirs[i].sub.push_back(j);
 }
 Bits shift(const Bits&b,int x)const{if(!x)return b;Bits r;if(cyc){int a=x/64,s=x%64;for(int i=0;i<W;++i){int j=i+a;if(j<W){r.a[j]|=b.a[i]<<s;if(s&&j+1<W)r.a[j+1]|=b.a[i]>>(64-s);}}int y=M-x;a=y/64;s=y%64;for(int i=a;i<W;++i){int j=i-a;r.a[j]|=b.a[i]>>s;if(s&&j>0)r.a[j-1]|=b.a[i]<<(64-s);}if(M%64)r.a[W-1]&=(1ULL<<(M%64))-1;}
 else {for(int i=0;i<W;++i){uint64_t w=b.a[i];while(w){int j=__builtin_ctzll(w);w&=w-1;r.put(add[x][64*i+j]);}}}return r;}
 bool aperiodic(const Bits&b,int n)const{for(int x:primeShift)if(n%ord[x]==0&&b.eq(shift(b,x),W))return false;return true;}
};
void partitions(int n,int maxv,vector<int>&p,vector<vector<int>>&a){if(!n){a.push_back(p);return;}for(int k=min(n,maxv);k>=1;--k){p.push_back(k);partitions(n-k,k,p,a);p.pop_back();}}
vector<vector<int>> types(int M){vector<vector<int>> d{{1}};for(int p=2;p<=M;++p)if(M%p==0){int k=0;while(M%p==0){M/=p;++k;}vector<vector<int>> a;vector<int> v;if(p==2)a.push_back({k});else partitions(k,k,v,a);vector<vector<int>> b;for(auto&x:d)for(auto&y:a){vector<int>z=x;z.resize(max(z.size(),y.size()),1);for(int i=0;i<(int)y.size();++i)for(int j=0;j<y[i];++j)z[i]*=p;b.push_back(move(z));}d.swap(b);}return d;}
struct Search{
 const Group&G;const Row&R;ActualDP&dp;int p,u,m,K,Nmax,anchorOrder=0;vector<int> count,used,sel,gcdCoord;vector<Bits> sr;vector<vector<int>> remLower;vector<vector<vector<int>>> maxChosen;vector<Bits> subSupport;Bits half;vector<int> halfLower;vector<vector<int>> halfCap;vector<vector<vector<int>>> payCap;long long spanPrune=0,originSupportPrune=0,filterPrune=0,lookaheadPrune=0,halfPrune=0,payPrune=0,symPrune=0;long long nodes=0,leaves=0,found=0,colourPrune=0,shortPrune=0,originPrune=0,supportPrune=0;bool any=false;long long limit=0;bool cut=false;
 Search(const Group&g,const Row&r,ActualDP &a,int pp,int uu,int n,long long lim=0):G(g),R(r),dp(a),p(pp),u(uu),m(2*p+u),K(max(0,r.D[0].B)),Nmax(n),count(g.groups.size()),used(g.dirs.size()),gcdCoord(g.mod),sr(K+1),subSupport(g.groups.size()),limit(lim){for(auto &b:subSupport)b.put(0);half.put(0);for(auto&b:sr)b.put(0);remLower.assign(p+1,vector<int>(u+1));for(int i=0;i<=p;++i)for(int j=0;j<=u;++j){int k=2*i+j;int paired= i?2*Qweak(i)-1:1;remLower[i][j]=max({k<m?F(k):1,paired+F(j)-1,dp.at(i,j,dp.nd-1).O});}
 // Maximal possible size of the selected support given residual pair and
 // singleton counts and the exact selected span order. Max over residual
 // span orders, relaxing existence of compatible actual subgroups.
 maxChosen.assign(p+1,vector<vector<int>>(u+1,vector<int>(dp.nd,0)));
 for(int i=0;i<=p;++i)for(int j=0;j<=u;++j)for(int k=0;k<dp.nd;++k){
  int J=dp.dp.js[k];int selected=m-2*i-j;
  if(selected==0){maxChosen[i][j][k]=k==0?1:0;continue;}
  for(int l=0;l<dp.nd;++l){int H=dp.dp.js[l]; if(J*H%G.M)continue;int h=J*H/G.M;if(J%h||H%h)continue; auto &z=dp.at(i,j,l);if(z.L>z.U)continue;
  int b=min(Nmax-z.L+1,Nmax*h/z.L);maxChosen[i][j][k]=max(maxChosen[i][j][k],b);}
  auto &z=dp.at(p-i,u-j,k);maxChosen[i][j][k]=min(maxChosen[i][j][k],min(z.U,Nmax*J/G.M));
 }
 // An actual paired half is valid and its full support U obeys
 // 2|U|+F(u)-2<=N. For each pair prefix and span, couple it to
 // every possible complementary paired-half span and their sum span.
 halfLower.assign(p+1,1);halfCap.assign(p+1,vector<int>(dp.nd,0));
 for(int k=1;k<=p;++k)halfLower[k]=dp.dp.at(k,0,dp.nd-1).origin;
 int wholeCap=(Nmax-F(u)+2)/2;
 for(int k=1;k<=p;++k)for(int j=1;j<dp.nd;++j){int J=dp.dp.js[j];auto &b=dp.dp.at(k,0,j);if(b.L>b.U)continue;for(int h=0;h<dp.nd;++h){int H=dp.dp.js[h];auto &r=dp.dp.at(p-k,0,h);if(r.L>r.U)continue;for(int z=max(j,h);z<dp.nd;++z){int Z=dp.dp.js[z];if(Z%J||Z%H||J*H%Z)continue;int I=J*H/Z;if(J%I||H%I)continue;auto &full=dp.dp.at(p,0,z);if(full.L>full.U)continue;int U=min({wholeCap,full.U,(Nmax*Z/G.M+1)/2});if(U<full.L)continue;halfCap[k][j]=max(halfCap[k][j],min(U-r.L+1,U*I/r.L));}}halfCap[k][j]=min(halfCap[k][j],b.U);}
 // Full T-fibre payment: for each possible lifted even subgroup P,
 // precompute the largest admissible number of occupied full-fibre
 // P-cosets, conditional on actual selected count and P-origin count.
 for(int j:G.evenGroups){int h=G.sz[j],q=G.M/h,amax=G.cap[j];vector<vector<int>> tab(m+1,vector<int>(amax+1,-1));for(int n=0;n<=m;++n)for(int a0=0;a0<=min(n,amax);++a0){for(int a=a0;a<=min(amax,a0+m-n);++a){int L=max(F(a),h/2);if(L>=h||q*L>Nmax)continue;int c=m-n-a+a0,z=max(c+1,Z(c,h/2));int d=min(q-1,(Nmax-q*L)/(h-L))-z+1;tab[n][a0]=max(tab[n][a0],d);}}payCap.push_back(move(tab));}
 }
 static int Qweak(int s){return s<=3?s*(s+1)/2+1:s*(s+1)/2;}
 Bits expand(const Bits&b,int i,int w)const{auto &d=G.dirs[i];Bits nb=b;nb.join(G.shift(b,d.x),G.W);if(w==2)nb.join(G.shift(b,d.nx),G.W);return nb;}
 bool origin_ok(int i,int w){for(int h:G.dirs[i].sub){if(count[h]+w>G.cap[h])return false;auto nb=expand(subSupport[h],i,w);if(nb.count(G.W)* (G.M/G.sz[h])>Nmax){++originSupportPrune;return false;}}return true;}
 // The selected span is the smallest subgroup containing all selected terms.
 int span(int chosen,int i=-1,int w=0)const{if(!chosen)return 0;int J=G.M;if(i>=0){for(int h:G.dirs[i].sub)if(G.sz[h]<J&&count[h]+w==chosen)J=G.sz[h];}else for(int h=0;h<(int)G.groups.size();++h)if(G.sz[h]<J&&count[h]==chosen)J=G.sz[h];return dp.dp.idx[J];}
 bool fibrePay(const Bits&b,int n,int i,int w,bool ishalf){ // all counts are still those before the proposed addition
 vector<int> xs;for(int k=0;k<G.W;++k){uint64_t z=b.a[k];while(z){int x=64*k+__builtin_ctzll(z);z&=z-1;int y=G.add[x][G.t];if(x<y&&b.get(y))xs.push_back(x);}}if(xs.empty())return true;
 // A candidate witness P must be even. In the half calculation the
 // actual selected terms are only one of each already chosen pair.
 for(int k=0;k<(int)G.evenGroups.size();++k){int h=G.evenGroups[k],a0=count[h];if(i>=0&&G.groups[h].get(G.dirs[i].x))a0+=w;if(ishalf){assert(a0%2==0);a0/=2;}if(a0>G.cap[h])continue;int cap=payCap[k][n][a0];if(cap<1)continue;if((int)xs.size()<=cap)return true;Bits seen;for(int x:xs)seen.put(G.coset[k][x]);if(seen.count(G.W)<=cap)return true;}++payPrune;return false;
 }
 bool support_ok(const Bits&b,int i,int w,int pp,int uu){auto nb=expand(b,i,w);int n=nb.count(G.W),chosen=m-2*pp-uu;int j=span(chosen,i,w);auto &z=dp.at(p-pp,u-uu,j);if(n<z.L||n>maxChosen[pp][uu][j]||n>Nmax-remLower[pp][uu]+1){++spanPrune;return false;}
 if(w==2){auto nh=expand(half,i,1);int b=nh.count(G.W),k=p-pp;auto &t=dp.dp.at(k,0,j);if(b<t.L||b>halfCap[k][j]){++halfPrune;return false;}if(!fibrePay(nh,k,i,w,true))return false;}
 if(!fibrePay(nb,chosen,i,w,false)){return false;}return true;}
 bool pair_support_ok(const Bits&b,int i,int j,int w,int pp,int uu){auto nb=expand(expand(b,i,w),j,w);int n=nb.count(G.W),r=2*pp+uu;int L;if(w==2)L=remLower[pp-2][uu];else if(!pp)L=remLower[0][uu-2];else L=F(r-2);if(n>Nmax-L+1){++lookaheadPrune;return false;}if(w==2){auto bh=expand(expand(half,i,1),j,1);if(bh.count(G.W)>(Nmax-F(u)+2)/2-halfLower[pp-2]+1){++halfPrune;return false;}}return true;}
 // For every actual subgroup of possible residual span, test candidate counts
 // and exact intersection with the current span. The full span is included.
 bool completion(const Bits&b,int pp,int uu,const vector<int>&v,const vector<int>&pv){int selected=m-2*pp-uu,J=dp.dp.js[span(selected)],n=b.count(G.W);if(J==1)return true;int sh=-1;if(J<G.M)for(int h=0;h<(int)G.groups.size();++h)if(G.sz[h]==J&&count[h]==selected){sh=h;break;}assert(J==G.M||sh>=0);
 for(int h=-1;h<(int)G.groups.size();++h){int H=h<0?G.M:G.sz[h],inter;if(H==G.M)inter=J;else if(J==G.M)inter=H;else {inter=0;for(int k=0;k<G.W;++k)inter+=__builtin_popcountll(G.groups[h].a[k]&G.groups[sh].a[k]);}if(J*H!=G.M*inter)continue;auto &z=dp.at(pp,uu,dp.dp.idx[H]);if(z.L>z.U||n+z.L-1>Nmax||n*z.L>Nmax*inter)continue;if(h<0)return true;int nv=0,np=0;for(int i:v)nv+=G.groups[h].get(G.dirs[i].x);for(int i:pv)np+=G.groups[h].get(G.dirs[i].x);if(nv>=pp+uu&&np>=pp)return true;}++spanPrune;return false;}

 bool short_ok(const vector<Bits>&a,int i,int w)const{auto&d=G.dirs[i];if(K>=1&&(a[K-1].get(G.add[G.t][d.x])||a[K-1].get(G.add[G.t][d.nx])))return false;if(w==2&&K>=2&&(a[K-2].get(G.add[G.t][d.xx])||a[K-2].get(G.add[G.t][d.nxx])))return false;return true;}
 bool compat(const vector<Bits>&a,int i,int j,int w)const{if(G.dirs[i].conf==j)return false;auto&x=G.dirs[i];auto&y=G.dirs[j];for(int c=1;c<=w;++c)for(int d=1;d<=w;++d)if(c+d<=K){int z=c==1?x.x:x.xx,v=d==1?y.x:y.xx,nv=d==1?y.nx:y.nxx;auto&b=a[K-c-d];if(b.get(G.add[G.t][G.add[z][v]])||b.get(G.add[G.t][G.add[z][nv]]))return false;}return true;}
 bool colour(const Bits&b,const vector<Bits>&a,const vector<int>&v,int w,int need,int pp,int uu){if(need<=1||v.size()<size_t(need))return v.size()>=size_t(need);vector<vector<int>> c;for(int x:v){bool ok=false;for(auto&z:c){bool all=true;for(int y:z)if(compat(a,x,y,w)&&pair_support_ok(b,x,y,w,pp,uu)){all=false;break;}if(all){z.push_back(x);ok=true;break;}}if(!ok){c.push_back({x});if((int)c.size()>=need)return true;}}++colourPrune;return false;}
 bool canonical(int i)const{int x=G.dirs[i].x,y=G.dirs[i].nx,z=0,w=0,d=G.mod.size();for(int j=0;j<d;++j){auto &v=G.unitMin[j].at(gcdCoord[j]);z+=G.base[j]*v[x/G.base[j]%G.mod[j]];w+=G.base[j]*v[y/G.base[j]%G.mod[j]];}if(min(z,w)!=x)return false;
 // A coordinate shear i <- i + c*(mod[i]/gcd(mod[i],mod[j]))*j
 // is invertible. It fixes the prefix iff c is a multiple of
 // gcd(mod[i],mod[j])/gcd(gcd(mod[i],mod[j]),gcdCoord[j]).
 for(int a=0;a<d;++a){int n=G.mod[a],xa=x/G.base[a]%n,ya=y/G.base[a]%n;auto &v=G.unitMin[a].at(gcdCoord[a]);for(int b=0;b<d;++b)if(a!=b){int g=gcd(n,G.mod[b]),step=g/gcd(g,gcdCoord[b]);if(step==g)continue;int xb=x/G.base[b]%G.mod[b],yb=y/G.base[b]%G.mod[b];for(int c=step;c<g;c+=step){int zz=z+G.base[a]*(v[(xa+c*(n/g)*xb)%n]-v[xa]);int ww=w+G.base[a]*(v[(ya+c*(n/g)*yb)%n]-v[ya]);if(min(zz,ww)<x)return false;}}}return true;}
 void choose(int i,int w,bool on){auto&d=G.dirs[i];int j=on?1:-1;used[i]+=j;if(d.conf!=i)used[d.conf]+=j;for(int h:d.sub)count[h]+=j*w;if(on)sel.push_back(w==2?i+1:-i-1);else sel.pop_back();}
 void next(const Bits&b,const vector<Bits>&a,int i,int w,int pp,int uu,int lp,int ls){if(!canonical(i)){++symPrune;return;}auto&d=G.dirs[i];Bits nb=expand(b,i,w);int n=nb.count(G.W),r=2*pp+uu;int chosen=m-r;
 if(!support_ok(b,i,w,pp,uu)||n>Nmax-remLower[pp][uu]+1||(chosen<m&&n<F(chosen))||!G.aperiodic(nb,n)){++supportPrune;return;}vector<Bits> na=a;for(int k=1;k<=K;++k){na[k].join(G.shift(a[k-1],d.x),G.W);na[k].join(G.shift(a[k-1],d.nx),G.W);if(w==2&&k>=2){na[k].join(G.shift(a[k-2],d.xx),G.W);na[k].join(G.shift(a[k-2],d.nxx),G.W);}}assert(!na[K].get(G.t));auto oldgcd=gcdCoord;for(int j=0;j<(int)G.mod.size();++j)gcdCoord[j]=gcd(gcdCoord[j],d.x/G.base[j]%G.mod[j]);Bits oldhalf=half;if(w==2)half=expand(half,i,1);vector<Bits> old;for(int h:d.sub){old.push_back(subSupport[h]);subSupport[h]=expand(subSupport[h],i,w);}choose(i,w,true);dfs(nb,na,pp,uu,lp,ls);choose(i,w,false);for(int k=0;k<(int)d.sub.size();++k)subSupport[d.sub[k]]=old[k];half=oldhalf;gcdCoord.swap(oldgcd);}
 void dfs(const Bits&b,const vector<Bits>&a,int pp,int uu,int lp,int ls){if(cut)return;if(limit&&nodes>=limit){cut=true;return;}++nodes;if(!pp&&!uu){++leaves;++found;any=true;cout<<"HIT size="<<b.count(G.W)<<" terms";for(int k:sel)cout<<' '<<(k>0?"pair":"single")<<':'<<G.dirs[abs(k)-1].x;cout<<'\n';return;}
 vector<int> v,pv;for(int i=0;i<(int)G.dirs.size();++i){if(used[i]||(!pp&&i<=ls))continue;auto&d=G.dirs[i];if(!pp&&anchorOrder&&p==0&&d.ord>anchorOrder)continue;if(!short_ok(a,i,1)){++shortPrune;continue;}if(!origin_ok(i,1)){++originPrune;continue;}bool ispair=pp&&i>lp&&d.pair&&(!anchorOrder||d.ord<=anchorOrder)&&short_ok(a,i,2)&&origin_ok(i,2)&&support_ok(b,i,2,pp-1,uu);bool issingle=uu&&support_ok(b,i,1,pp,uu-1);if(ispair)pv.push_back(i);if(issingle||ispair)v.push_back(i);else ++filterPrune;}
 if((int)v.size()<pp+uu||(int)pv.size()<pp){return;}int n=m-2*pp-uu;if(!completion(b,pp,uu,v,pv))return;if(n>=2){if(!colour(b,a,v,1,pp+uu,pp,uu))return;if(pp>1&&!colour(b,a,pv,2,pp,pp,uu))return;}
 if(pp){for(size_t k=0;k<pv.size()&&pv.size()-k>=size_t(pp)&&!cut;++k)next(b,a,pv[k],2,pp-1,uu,pv[k],-1);}else for(size_t k=0;k<v.size()&&v.size()-k>=size_t(uu)&&!cut;++k)next(b,a,v[k],1,0,uu-1,-1,v[k]);}
 void run(){Bits b;b.put(0); // Normalize one maximal-order direction by independent coordinate units.
 for(int i=0;i<(int)G.dirs.size()&&!cut;++i){auto&d=G.dirs[i];if(!canonical(i))continue;int w=p?2:1;if(w==2&&!d.pair)continue;if(!origin_ok(i,w)||!short_ok(sr,i,w))continue;anchorOrder=d.ord;next(b,sr,i,w,p-(w==2),u-(w==1),-1,-1);} }
};

int main(int argc,char**argv){assert(argc>=3);int lo=atoi(argv[1]),hi=atoi(argv[2]);assert(lo>=24&&hi<=34&&lo<=hi);long long lim=argc>3?atoll(argv[3]):0;string input=argc>4?argv[4]:"actual80-24-30.tsv";ifstream in(input);assert(in);initparts(hi);string line;long long rows=0,closed=0,hits=0,cuts=0,nodes=0;auto start=chrono::steady_clock::now();ofstream out("enhanced-"+to_string(lo)+"-"+to_string(hi)+".tsv");int pm=-1,pM=-1;unique_ptr<Row> r;unique_ptr<SpanDP> sd;unique_ptr<ActualDP> ad;
while(getline(in,line)){istringstream s(line);int m,M,u,n,N=0;s>>m>>M>>u;while(s>>n)N=max(N,n);if(m<lo||m>hi)continue;if(m!=pm||M!=pM){pm=m;pM=M;ad.reset();sd.reset();r=make_unique<Row>(m,M);sd=make_unique<SpanDP>(*r,m-1);sd->compute();ad=make_unique<ActualDP>(*sd);ad->compute();}++rows;bool cut=false,any=false;for(auto&d:types(M)){Group g(d,*r);Search q(g,*r,*ad,(m-u)/2,u,N,lim);q.run();nodes+=q.nodes;cut|=q.cut;any|=q.any;cerr<<"m="<<m<<" M="<<M<<" u="<<u<<" type=";for(int x:d)cerr<<x<<',';cerr<<" nodes="<<q.nodes<<" leaves="<<q.leaves<<" colour="<<q.colourPrune<<" short="<<q.shortPrune<<" origin="<<q.originPrune<<" support="<<q.supportPrune<<" span="<<q.spanPrune<<" originSupport="<<q.originSupportPrune<<" filter="<<q.filterPrune<<" lookahead="<<q.lookaheadPrune<<" half="<<q.halfPrune<<" payment="<<q.payPrune<<" symmetry="<<q.symPrune<<" cut="<<q.cut<<" sec="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<'\n';}if(any)++hits;else if(cut)++cuts;else ++closed;if(any||cut)out<<line<<'\n';}cout<<"rows="<<rows<<" closed="<<closed<<" hits="<<hits<<" cuts="<<cuts<<" nodes="<<nodes<<'\n';return 0;}
