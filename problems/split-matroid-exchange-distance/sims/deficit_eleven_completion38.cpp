#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <chrono>
#include <functional>
#include <iostream>
#include <numeric>
#include <unordered_map>
#include <unordered_set>
#include <vector>
using namespace std;
using M=uint64_t;
int pc(M a){return __builtin_popcountll(a);}int low(M a){return __builtin_ctzll(a);}M bit(int i){return M(1)<<i;}
struct T{int r,w,z,u,v;};
struct Prof{int a,b,q,w0,h,Q,S,D,nr,np;vector<T> ts;vector<vector<int>> patterns;vector<vector<M>> roots;};
struct Cand{M m;int src,e;};
struct Bits{
 vector<M>a;Bits(){}Bits(int n):a(n){}void set(int i){a[i>>6]|=bit(i&63);}bool any()const{for(M x:a)if(x)return true;return false;}
 int count()const{int s=0;for(M x:a)s+=pc(x);return s;}
 void intersect(const Bits&b){for(int i=0;i<(int)a.size();i++)a[i]&=b.a[i];}
 void add(const Bits&b){for(int i=0;i<(int)a.size();i++)a[i]|=b.a[i];}
 bool hits(const Bits&b)const{for(int i=0;i<(int)a.size();i++)if(a[i]&b.a[i])return true;return false;}
 template<class F> void each(F f)const{for(int z=0;z<(int)a.size();z++)for(M v=a[z];v;v&=v-1)f((z<<6)+low(v));}
};
struct Kernel{
 int k,d,cap,n,N,W,sourceA,S;M L,O,allpts;vector<M>X,XR;vector<int>wX;vector<Cand>C;vector<Bits> byp,bypair,ca,co,group;Bits allC,novel;
 vector<vector<pair<int,int>>> fo;vector<int> freeMax;struct MH{size_t operator()(const vector<M>&v)const{size_t h=0;for(M x:v)h^=x+0x9e3779b97f4a7c15ULL+(h<<6)+(h>>2);return h;}};unordered_map<vector<M>,bool,MH>matchCache;
 unordered_map<uint64_t,Bits>thirdCache;vector<M>outX;vector<int>incX;
 long long nodes=0,complete=0,zeros=0,parts=0;bool stop=false;
 Kernel(int k_,int d_,const Prof&p,const vector<M>&root):k(k_),d(d_),cap(2*k-d),n(3*k),sourceA(p.a),S(p.S-p.a),X(root){
  L=X[0];allpts=bit(n)-1;O=allpts^L;for(int i=0;i<k;i++)XR.push_back(M(7)<<(3*i));wX.push_back(p.w0);for(T t:p.ts)wX.push_back(t.w);
  gen();N=C.size();W=(N+63)/64;allC=Bits(W);novel=Bits(W);byp.assign(n,Bits(W));bypair.assign(n*n,Bits(W));group.assign(X.size(),Bits(W));
  for(int i=0;i<N;i++){allC.set(i);if(C[i].src<0)novel.set(i);if(C[i].src>=0)group[C[i].src+1].set(i);M m=C[i].m;for(M v=m;v;v&=v-1){int a=low(v);byp[a].set(i);for(M u=v&(v-1);u;u&=u-1)bypair[a*n+low(u)].set(i);}}
  ca.assign(N,Bits(W));co.assign(N,Bits(W));for(int i=0;i<N;i++){M m=C[i].m;Bits bad(W),hit(W);for(M v=m;v;v&=v-1){int a=low(v);if(O&bit(a))hit.add(byp[a]);for(M u=v&(v-1);u;u&=u-1)bad.add(bypair[a*n+low(u)]);}ca[i]=allC;for(int z=0;z<W;z++)ca[i].a[z]&=~bad.a[z];co[i]=ca[i];co[i].intersect(hit);}
  vector<M>paired;M covered=0,forced=0;vector<int>slack;incX.assign(k,0);
  for(int j=0;j<(int)X.size();j++){M a=0,b=0;for(int i=0;i<k;i++)if(pc(X[j]&XR[i])==2){a|=X[j]&XR[i];b|=XR[i]&~X[j];if(wX[j])incX[i]|=1<<j;}paired.push_back(a);outX.push_back(b);assert(!(covered&b));covered|=b;int t=pc(b)-2*wX[j];assert(t>=0);slack.push_back(t);if(!t)forced|=b;}
  freeMax.resize(1<<X.size());for(int s=0;s<(int)freeMax.size();s++){array<int,48>wt{};for(int j=0;j<(int)X.size();j++)if(s>>j&1)for(M v=paired[j];v;v&=v-1)wt[low(v)]++;int z=0;for(M v=allpts&~covered;v;v&=v-1)z+=wt[low(v)];for(int j=0;j<(int)X.size();j++){int cnt[3]={};for(M v=outX[j];v;v&=v-1)cnt[wt[low(v)]]++;int t=slack[j];for(int a=2;a>=0;a--){int u=min(t,cnt[a]);z+=a*u;t-=u;}}freeMax[s]=z;}
  fo.resize(n*n*n);for(M v=allpts;v;v&=v-1){int a=low(v);for(M u=v&(v-1);u;u&=u-1){int b=low(u);for(M w=u&(u-1);w;w&=w-1){int c=low(w);M t=bit(a)|bit(b)|bit(c);if(!basis(t))continue;auto&F=fo[(a*n+b)*n+c];for(int i=0;i<k;i++){if(pc(t&XR[i])>=2)continue;for(int j=0;j<(int)X.size();j++)if((incX[i]>>j&1)&&!(t&XR[i]&X[j])){M U=t&outX[j]&~XR[i];bool yes=false;for(M p=U;p;p&=p-1)for(M q=p&(p-1);q;q&=q-1)if(!(forced&(t^bit(low(p))^bit(low(q)))))yes=true;if(yes)F.emplace_back(i,j);}}}}}
 }
 bool basis(M t){for(M l:X)if((t&l)==t)return false;return true;}
 const vector<pair<int,int>>& forward(M t){assert(pc(t)==3);int a=low(t);t&=t-1;int b=low(t);t&=t-1;int c=low(t);return fo[(a*n+b)*n+c];}
 void gen(){
  for(int j=1;j<(int)X.size();j++){M V=X[j],forbid=V;for(int z=0;z<(int)X.size();z++)if(z!=j&&(V&X[z]))forbid|=X[z];for(M r:XR)if(pc(r&V)==2)forbid|=r;M pos=allpts&~forbid;
   function<void(M,M,int)>f=[&](M m,M rem,int e){C.push_back({m,j-1,e});if(e>=S||pc(m)>=cap)return;for(M v=rem;v;v&=v-1){M p=v&-v;M t=m|p;bool ok=basisRow(t);for(int z=0;z<(int)X.size();z++)if(z!=j&&pc(t&X[z])>1)ok=false;if(ok)f(t,v&(v-1),e+1);}};f(V,pos,0);
  }
  vector<M>bad(n);for(int i=0;i<n;i++){bad[i]=bit(i);for(M l:X)if(l&bit(i))bad[i]|=l;}
  function<void(M,M,int)>f=[&](M m,M rem,int sz){if(sz>=6&&sz%2==0)C.push_back({m,-1,0});if(sz>=cap/2*2||sz+pc(rem)<6)return;for(M v=rem;v;v&=v-1){int p=low(v);M t=m|bit(p);if((t&XR[p/3])==XR[p/3])continue;f(t,(v&(v-1))&~bad[p],sz+1);}};f(0,allpts,0);
 }
 bool basisRow(M t){for(M r:XR)if((t&r)==r)return false;return true;}
 const Bits& third(int i,int j){if(i>j)swap(i,j);uint64_t key=uint64_t(i)*N+j;auto it=thirdCache.find(key);if(it!=thirdCache.end())return it->second;Bits v(W);M A=C[i].m&O,B=C[j].m&O,p=A&B;if(pc(p)==1){for(M u=A&~p;u;u&=u-1)for(M w=B&~p;w;w&=w-1){int a=low(u),b=low(w);M t=p|bit(a)|bit(b);if(!forward(t).empty())v.add(bypair[min(a,b)*n+max(a,b)]);}v.intersect(ca[i]);v.intersect(ca[j]);}return thirdCache.emplace(key,move(v)).first->second;}
 bool canmatch(vector<M> zs,int b,int a,int q){sort(zs.begin(),zs.end());auto it=matchCache.find(zs);if(it!=matchCache.end())return it->second;bool ans=canmatch0(zs,b,a,q);matchCache.emplace(move(zs),ans);return ans;}
 bool canmatch0(const vector<M>& zs,int b,int a,int q){
  // Match known target zero rows to distinct source centers/slots. Then
  // complete the remaining source center assignment (no demand restrictions).
  vector<const vector<pair<int,int>>*> F;for(M t:zs){const auto&f=forward(t);if(f.empty())return false;F.push_back(&f);}sort(F.begin(),F.end(),[](auto a,auto b){return a->size()<b->size();});vector<int> cx=wX;M usedpts=0;for(M t:zs)usedpts|=t;
  function<bool(int,int)>dfs=[&](int j,int used){if(j==(int)F.size()){
   if(cx[0]>a+b-(int)zs.size())return false;
   int DL=0;for(int l=0;l<(int)outX.size();l++){int available=pc(outX[l]&~usedpts);if(available<2*cx[l])return false;DL+=min(2*cx[l],pc(outX[l]&L&~usedpts));}if(DL<q)return false;
   vector<int>slots;for(int z=0;z<(int)cx.size();z++)for(int s=0;s<cx[z];s++)slots.push_back(z);vector<int>match(slots.size(),-1);function<bool(int,int)>aug=[&](int i,int seen){for(int a=0;a<(int)slots.size();a++)if(!(seen>>a&1)&&(incX[i]>>slots[a]&1)){if(match[a]<0||aug(match[a],seen|(1<<a))){match[a]=i;return true;}}return false;};for(int i=0;i<k;i++)if(!(used>>i&1)&&!aug(i,0))return false;return true;}for(auto [i,l]:*F[j])if(!(used>>i&1)&&cx[l]){cx[l]--;bool y=dfs(j+1,used|(1<<i));cx[l]++;if(y)return true;}return false;};return dfs(0,0);
 }
 bool fullTarget(const Prof&p,const vector<M>&H,const vector<M>&Z,vector<M>&result){
  int h=p.h,b=p.b;vector<M>Y{L};Y.insert(Y.end(),H.begin(),H.end());vector<int>wY{p.w0};for(T t:p.ts)wY.push_back(t.w);
  M rem=allpts;for(M t:Z)rem^=t;
  vector<int>cU,cV;for(T t:p.ts){cU.push_back(t.u);cV.push_back(t.v);}
  struct R{M t;int c,U,V;};vector<R>C;vector<vector<int>>by(n);
  for(M a=rem;a;a&=a-1)for(M q=a&(a-1);q;q&=q-1)for(M r=q&(q-1);r;r&=r-1){M t=bit(low(a))|bit(low(q))|bit(low(r));int c=pc(t&L);if(c<1||c>2||forward(t).empty())continue;int U=0,V=0;bool ok=true;
   for(int j=0;j<h;j++){int z=pc(t&H[j]);if(z==3){ok=false;break;}if(z==2){if(t&H[j]&L){if(!cV[j]){ok=false;break;}V|=1<<j;}else{if(!cU[j]){ok=false;break;}U|=1<<j;}}}if(!ok||(c==1&&!(U|V))||(c==2&&!p.w0&&!(U|V)))continue;
   // At least one possible reverse witness line and source index, ignoring donors.
   bool rev=false;for(auto [i,j]:forward(t))for(int z=0;z<(int)Y.size();z++)if(wY[z]&&pc(t&Y[z])==2&&!(XR[i]&t&Y[z])&&pc(XR[i]&~(t|Y[z]))>=2)rev=true;if(!rev)continue;
   for(M v=t;v;v&=v-1)by[low(v)].push_back(C.size());C.push_back({t,c,U,V});
  }
  vector<M>ys=Z;bool success=false;
  auto both=[&](){parts++;vector<M>outY(Y.size());for(int j=0;j<(int)Y.size();j++)for(M t:ys)if(pc(t&Y[j])==2)outY[j]|=t&~Y[j];
   struct Opt{int row,x,y;};vector<vector<Opt>>op(k);for(int z=0;z<k;z++){M t=ys[z];for(auto [i,j]:forward(t))for(int l=0;l<(int)Y.size();l++)if(wY[l]&&pc(t&Y[l])==2&&!(XR[i]&t&Y[l])&&pc(XR[i]&outY[l]&~t)>=2)op[i].push_back({z,j,l});}for(auto&o:op)if(o.empty())return false;
   vector<int>cx=wX,cy=wY;result.resize(k);
   function<bool(int,int)>assign=[&](int left,int used){if(!left)return true;int i=-1;vector<Opt>best;for(int u=0;u<k;u++)if(left>>u&1){vector<Opt>v;for(auto z:op[u])if(!(used>>z.row&1)&&cx[z.x]&&cy[z.y])v.push_back(z);if(v.empty())return false;if(i<0||v.size()<best.size()){i=u;best=move(v);}}for(auto z:best){cx[z.x]--;cy[z.y]--;result[i]=ys[z.row];bool yes=assign(left^(1<<i),used|(1<<z.row));cx[z.x]++;cy[z.y]++;if(yes)return true;}return false;};return assign((1<<k)-1,0);
  };
  function<void(M,int,int)>fill=[&](M rem,int a,int q){if(success)return;if(!rem){if(a||q||any_of(cU.begin(),cU.end(),[](int c){return c!=0;})||any_of(cV.begin(),cV.end(),[](int c){return c!=0;}))return;success=both();return;}vector<int>best;bool first=true;for(M v=rem;v;v&=v-1){vector<int>opts;for(int z:by[low(v)]){auto R=C[z];if((R.t&rem)!=R.t||!(R.c==1?a:q))continue;bool ok=true;for(int j=0;j<h;j++)if(((R.U>>j&1)&&!cU[j])||((R.V>>j&1)&&!cV[j]))ok=false;if(ok)opts.push_back(z);}if(opts.empty())return;if(first||opts.size()<best.size()){first=false;best=move(opts);}}for(int z:best){auto R=C[z];for(int j=0;j<h;j++){cU[j]-=R.U>>j&1;cV[j]-=R.V>>j&1;}ys.push_back(R.t);fill(rem^R.t,a-(R.c==1),q-(R.c==2));ys.pop_back();for(int j=0;j<h;j++){cU[j]+=R.U>>j&1;cV[j]+=R.V>>j&1;}}};
  fill(rem,p.a,p.q);return success;
 }
 void solve(const Prof&p,int pi,int pj,int rootid){
  matchCache.clear();int h=p.h,b=p.b,YS=p.S-p.a;if(p.q>freeMax[1]+sourceA)return;int DY=2*pc(O);for(T t:p.ts)DY-=2*t.r-t.v;int must=0;vector<int>cx;for(int j=1;j<(int)X.size();j++){int c=max(0,2*pc(X[j]&O)-h);cx.push_back(c);if(c>DY)must|=1<<j;}
  vector<Bits>dom(h,Bits(W));for(int j=0;j<h;j++){T t=p.ts[j];for(int i=0;i<N;i++){auto [V,src,e]=C[i];if(src<0){if(pc(V)!=2*t.r||bool(V&L)!=bool(t.v))continue;}else{if(pc(V)<2*t.r||pc(V&O)<2*t.r-t.v||(t.v&&!(V&L))||t.r>freeMax[1<<(src+1)]+e||pc(V)-2*t.r>YS)continue;}dom[j].set(i);}if(!dom[j].any())return;}
  for(const vector<int>& Z:p.patterns){if(stop)return;vector<int>neighbors(h);vector<vector<int>>inc(h);for(int i=0;i<b;i++)for(int j=0;j<h;j++)if(Z[i]>>j&1){inc[j].push_back(i);neighbors[j]|=Z[i]^(1<<j);}vector<int>pick(h,-1);vector<M>zp(b);
   function<void(int,const vector<Bits>&,int,int,int,int,M,M,M)>rec;
   rec=[&](int rem,const vector<Bits>&av,int shared,int Q,int sc,int sy,M once,M twice,M allzp){if(stop)return;nodes++;if(!rem){if(must&~shared)return;int cc=0;for(int i=0;i<(int)cx.size();i++)if(!(shared>>(i+1)&1))cc+=cx[i];if(cc>2*DY)return;complete++;
     vector<M>H;for(int i:pick)H.push_back(C[i].m);vector<vector<M>>opts(b);for(int i=0;i<b;i++){vector<int>ls;for(int j=0;j<h;j++)if(Z[i]>>j&1)ls.push_back(j);if(ls.size()==3){if(pc(zp[i])!=3)return;for(int j=0;j<h;j++){int z=pc(H[j]&zp[i]);if(z==3||((Z[i]>>j&1)?z!=2:z>1)||(C[pick[j]].src<0&&z==1))return;}opts[i].push_back(zp[i]);continue;}auto add=[&](M t){if(pc(t)!=3||(t&(allzp^zp[i]))||forward(t).empty())return;int z=0;for(int j=0;j<h;j++){int c=pc(H[j]&t);if(c==3||(c==1&&C[pick[j]].src<0))return;if(c==2)z|=1<<j;}if(z==Z[i])opts[i].push_back(t);};if(ls.size()==2){for(M a=H[ls[0]]&O&~zp[i];a;a&=a-1)for(M q=H[ls[1]]&O&~zp[i];q;q&=q-1)add(zp[i]|bit(low(a))|bit(low(q)));}else{M A=H[ls[0]]&O;for(M a=A;a;a&=a-1)for(M q=a&(a-1);q;q&=q-1)for(M r=O&~A;r;r&=r-1)add(bit(low(a))|bit(low(q))|bit(low(r)));}if(opts[i].empty())return;}
     vector<int>ord(b);iota(ord.begin(),ord.end(),0);sort(ord.begin(),ord.end(),[&](int i,int j){return opts[i].size()<opts[j].size();});vector<M>out(b);function<void(int,M)>fill=[&](int j,M used){if(stop)return;if(j==b){if(!canmatch(out,b,p.a,p.q))return;zeros++;vector<M>result;if(fullTarget(p,H,out,result)){cout<<"SURVIVOR "<<pi<<" "<<pj<<" "<<rootid;for(M t:H)cout<<" "<<t;for(M t:out)cout<<" "<<t;for(M t:result)cout<<" "<<t;cout<<endl;stop=true;}return;}int i=ord[j];for(M t:opts[i])if(!(t&used)){out[i]=t;fill(j+1,used|t);}};fill(0,0);return;
    }if(__builtin_popcount(must&~shared)>__builtin_popcount(rem))return;
    int j=-1,best=1e9,b2=-1,b3=-1;for(int u=0;u<h;u++)if(rem>>u&1){int c=av[u].count();if(!c)return;int s=0;for(int i:inc[u])s+=__builtin_popcount(Z[i]&~rem);if(c<best||(c==best&&(s>b2||(s==b2&&(int)inc[u].size()>b3)))){j=u;best=c;b2=s;b3=inc[u].size();}}int nr=rem^(1<<j);T t=p.ts[j];
    av[j].each([&](int i){if(stop)return;auto[V,src,e]=C[i];int nc=sc+e,ny=sy+pc(V)-2*t.r;if(nc>S||ny>YS)return;int ns=shared,nQ=Q;M no=once,nt=twice;if(src>=0){ns|=1<<(src+1);nQ+=t.r;if(nQ>freeMax[ns]+sourceA+nc)return;}else{if(V&twice)return;no|=V;nt|=once&V;}if(__builtin_popcount(must&~ns)>__builtin_popcount(nr))return;
     auto old=zp;M nzp=allzp;bool valid=true;for(int ri:inc[j]){M add=0;for(int u=0;u<h;u++)if((Z[ri]&~rem)>>u&1){M a=V&C[pick[u]].m&O;if(pc(a)!=1||(a&(nzp|add))){valid=false;break;}add|=a;}if(!valid)break;zp[ri]|=add;nzp|=add;if(__builtin_popcount(Z[ri])==3&&!(Z[ri]&nr)){M a=zp[ri];if(pc(a)!=3||forward(a).empty()){valid=false;break;}}}
     if(valid){for(int ri=0;ri<b;ri++)if(zp[ri])for(int u=0;u<h;u++)if(u==j||(!(rem>>u&1)&&zp[ri]!=old[ri])){const auto &c=C[u==j?i:pick[u]];int z=pc(c.m&zp[ri]);if(z>2||(!(Z[ri]>>u&1)&&(z>1||(z&&c.src<0))))valid=false;}}
     if(valid){vector<M>full;for(M z:zp)if(pc(z)==3)full.push_back(z);if(!full.empty()&&!canmatch(full,b,p.a,p.q))valid=false;}
     if(valid){auto na=av;for(int u=0;u<h;u++)if(nr>>u&1){na[u].intersect(neighbors[j]>>u&1?co[i]:ca[i]);if(!na[u].any()){valid=false;break;}}
      if(valid)for(int ri=0;ri<b;ri++)if(zp[ri]!=old[ri]){Bits bad(W);for(M v=zp[ri];v;v&=v-1){int a=low(v);Bits hit=byp[a];hit.intersect(novel);bad.add(hit);for(M w=v&(v-1);w;w&=w-1)bad.add(bypair[a*n+low(w)]);}for(int u=0;u<h;u++)if((nr>>u&1)&&!(Z[ri]>>u&1)){for(int z=0;z<W;z++)na[u].a[z]&=~bad.a[z];if(!na[u].any())valid=false;}}
      if(valid)for(int ri:inc[j])if(__builtin_popcount(Z[ri])==3&&__builtin_popcount(Z[ri]&nr)==1){int u=__builtin_ctz(Z[ri]&nr),o=__builtin_ctz(Z[ri]&~nr&~(1<<j));na[u].intersect(third(i,pick[o]));if(!na[u].any()){valid=false;break;}}
      if(valid){for(int z=1;z<(int)X.size();z++)if((must&~ns)>>z&1){bool found=false;for(int u=0;u<h;u++)if((nr>>u&1)&&na[u].hits(group[z])){found=true;break;}if(!found){valid=false;break;}}}
      if(valid){pick[j]=i;rec(nr,na,ns,nQ,nc,ny,no,nt,nzp);pick[j]=-1;}}
     zp=move(old);
    });
   };
   rec((1<<h)-1,dom,1,p.q,0,0,0,0,0);
  }
 }
};
int main(int argc,char**argv){ios::sync_with_stdio(false);cin.tie(nullptr);int k,d,np;cin>>k>>d>>np;vector<Prof>P(np);for(auto&p:P){cin>>p.a>>p.b>>p.q>>p.w0>>p.h>>p.Q>>p.S>>p.D>>p.nr>>p.np;p.ts.resize(p.h);for(auto&t:p.ts)cin>>t.r>>t.w>>t.z>>t.u>>t.v;p.patterns.assign(p.np,vector<int>(p.b));for(auto&z:p.patterns)for(int&i:z)cin>>i;p.roots.assign(p.nr,vector<M>(p.h+1));for(auto&R:p.roots)for(M&l:R)cin>>l;}
 int ii=argc>1?atoi(argv[1]):-1,start=argc>2?atoi(argv[2]):1,end=argc>3?atoi(argv[3]):1000000000;for(int i=0;i<np;i++){if(ii>=0&&i!=ii)continue;const Prof&p=P[i];long long nodes=0,complete=0,zeros=0,parts=0,nC=0,nr=0;auto tm=chrono::steady_clock::now();for(int z=start-1;z<min(p.nr,end);z++){Kernel K(k,d,p,p.roots[z]);nC+=K.N;nr++;for(int j=0;j<np;j++){const Prof&q=P[j];if(make_pair(q.nr,j)<make_pair(p.nr,i)||q.b>d-k+p.D||p.b>d-k+q.D)continue;K.solve(q,i,j,z+1);if(K.stop)return 2;}nodes+=K.nodes;complete+=K.complete;zeros+=K.zeros;parts+=K.parts;if((z+1)%25==0)cout<<"progress "<<i<<" "<<z+1<<" nodes "<<nodes<<endl;}
 cout<<"profile "<<i<<" roots "<<nr<<" candidates "<<nC<<" nodes "<<nodes<<" complete "<<complete<<" zeros "<<zeros<<" partitions "<<parts<<" sec "<<chrono::duration<double>(chrono::steady_clock::now()-tm).count()<<endl;}
}
