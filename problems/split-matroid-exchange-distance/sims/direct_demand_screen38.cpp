#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <chrono>
#include <functional>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using M=uint64_t;
int pc(M a){return __builtin_popcountll(a);}int low(M a){return __builtin_ctzll(a);}M bit(int i){return M(1)<<i;}
struct T{int r,w,z,u,v;};
struct Prof{int a,b,q,w0,h,Q,S,D,nr,np;vector<T> ts;vector<vector<int>> patterns;vector<vector<M>> roots;};
struct Opt{int i,j,l,fi,fj,fl;M line;};
struct Forced{M mask;int centers;};
struct Kernel{
 int k,d,cap,n,bmask,minDL;M all,L;vector<int>suffixDL;vector<M>X,XR,pool,D,Y;vector<int>wX,center,F,owner,assign;vector<vector<int>> allowed;vector<vector<Opt>> opts;vector<vector<pair<int,int>>> loc;
 long long demands=0, options=0, nodes=0, dead=0,screened=0;bool stop=false;
 Kernel(int k_,int d_,const Prof&p,const vector<M>&root,int bmask_):k(k_),d(d_),cap(2*k-d),n(3*k),bmask(bmask_),X(root){
  minDL=bmask?max(0,k-d+__builtin_ctz(unsigned(bmask))):k+1;suffixDL.resize(X.size()+1);
  all=bit(n)-1;L=X[0];for(int i=0;i<k;i++)XR.push_back(M(7)<<(3*i));wX.push_back(p.w0);for(auto t:p.ts)wX.push_back(t.w);
  for(M line:X){M P=0;for(M row:XR)if(pc(row&line)==2)P|=row&~line;pool.push_back(P);}
  D.resize(k);center.assign(k,-1);owner.resize(n);assign.resize(k);Y.resize(k);allowed.resize(k);opts.resize(k);loc.resize(n);
 }
 bool basis(M row){for(M line:X)if((line&row)==row)return false;return true;}
 // Close against the known distinct source lines. The reference line L is full.
 bool close(M &v){int j=-1;for(int z=0;z<(int)X.size();z++)if(pc(v&X[z])>=2){if(j>=0)return false;j=z;}if(j>=0){if(j==0&&(v&~L))return false;v|=X[j];for(int z=0;z<(int)X.size();z++)if(z!=j&&pc(v&X[z])>=2)return false;}if(pc(v)>cap)return false;for(M row:XR)if((row&v)==row)return false;return true;}
 bool lineAdd(vector<Forced>&ls,M v){if(!close(v))return false;int c=1;bool again=true;while(again){again=false;for(int j=0;j<(int)ls.size();j++)if(pc(v&ls[j].mask)>=2){v|=ls[j].mask;c+=ls[j].centers;ls.erase(ls.begin()+j);if(c>cap/4||!close(v))return false;again=true;break;}}ls.push_back({v,c});return true;}
 bool legalFree(int i,int p){M row=D[i]|bit(p);return pc(row)==3&&basis(row)&&!(row&XR[i]&X[center[i]]);}
 // All reverse options for center i and a fixed forward-demand assignment.
 bool makeOptions(int i,bool first=false){auto& out=opts[i];out.clear();M srcpair=XR[i]&X[center[i]],srcout=XR[i]&~srcpair;
  for(int fi:allowed[i]){M Ti=D[i]|bit(fi);M want=XR[i]&~Ti;bool mixed=bool(Ti&X[center[i]]);bool common=bool(Ti&XR[i]);if(mixed&&common)continue;
   if(mixed)want&=srcpair;
   for(M a=want;a;a&=a-1)for(M b=a&(a-1);b;b&=b-1){int pa=low(a),pb=low(b);
    for(auto [j,fj]:loc[pa]){if(j==i||fj==fi)continue;M Tj=D[j]|bit(fj);assert(Tj&bit(pa));
     for(auto [l,fl]:loc[pb]){if(l==i||l==j||fl==fi||fl==fj)continue;M Tl=D[l]|bit(fl);assert(Tl&bit(pb));
      M rest=(Tj^bit(pa))|(Tl^bit(pb));
      for(M u=Ti;u;u&=u-1){M pair=Ti^bit(low(u));if(mixed&&pair!=D[i])continue;if(pair&XR[i])continue;
       M line=pair|rest;assert(pc(line)==6);if(line&srcpair)continue;if((line&srcout)&&(common||pair!=D[i]))continue;
       if(!close(line))continue;
       if(line&srcpair)continue;if((line&srcout)&&(common||pair!=D[i]))continue;
       if((Ti&line)==Ti||(Tj&line)==Tj||(Tl&line)==Tl)continue;
       if(line&(bit(pa)|bit(pb)))continue;
       if(first)return true;
       out.push_back({i,j,l,fi,fj,fl,line});
      }
     }
    }
   }
  }
  sort(out.begin(),out.end(),[](auto a,auto b){return array<M,6>{M(a.fi),M(a.j),M(a.fj),M(a.l),M(a.fl),a.line}<array<M,6>{M(b.fi),M(b.j),M(b.fj),M(b.l),M(b.fl),b.line};});out.erase(unique(out.begin(),out.end(),[](auto a,auto b){return a.fi==b.fi&&a.j==b.j&&a.fj==b.fj&&a.l==b.l&&a.fl==b.fl&&a.line==b.line;}),out.end());options+=out.size();return !out.empty();
 }
 // Check option against a partial bijection and forced lines; copy exact state only on success.
 bool extend(const Opt&o,const vector<int>&as,M used,const vector<Forced>&ls,vector<int>&next,M&nu,vector<Forced>&nl){
  next=as;nu=used;for(auto [i,p]:array<pair<int,int>,3>{{{o.i,o.fi},{o.j,o.fj},{o.l,o.fl}}}){if(next[i]>=0){if(next[i]!=p)return false;}else{if(nu&bit(p))return false;next[i]=p;nu|=bit(p);}}
  nl=ls;if(!lineAdd(nl,o.line))return false;
  for(auto l:nl)for(int i=0;i<k;i++)if(next[i]>=0&&((D[i]|bit(next[i]))&l.mask)==(D[i]|bit(next[i])))return false;
  // Every unassigned row has a free-label completion compatible with all forced lines.
  for(int i=0;i<k;i++)if(next[i]<0){bool ok=false;for(int p:allowed[i])if(!(nu&bit(p))){M row=D[i]|bit(p);bool good=true;for(auto l:nl)if((row&l.mask)==row){good=false;break;}if(good){ok=true;break;}}if(!ok)return false;}
  return true;
 }
 bool search(int left,const vector<int>&as,M used,const vector<Forced>&ls){nodes++;if(!left){for(int i=0;i<k;i++)Y[i]=D[i]|bit(as[i]);return true;}
  int ix=-1;vector<int>best;vector<int>na;M nu;vector<Forced>nl;
  for(int i=0;i<k;i++)if(left>>i&1){vector<int>ok;for(int z=0;z<(int)opts[i].size();z++)if(extend(opts[i][z],as,used,ls,na,nu,nl)){ok.push_back(z);if(ix>=0&&ok.size()>=best.size())break;}if(ok.empty())return false;if(ix<0||ok.size()<best.size()){ix=i;best=move(ok);}if(best.size()==1)break;}
  assert(ix>=0);for(int z:best){if(!extend(opts[ix][z],as,used,ls,na,nu,nl))continue;if(search(left^(1<<ix),na,nu,nl))return true;}return false;
 }
 bool completeDemand(){demands++;M used=0;fill(owner.begin(),owner.end(),-1);for(int i=0;i<k;i++){assert(pc(D[i])==2&&!(used&D[i]));used|=D[i];for(M v=D[i];v;v&=v-1)owner[low(v)]=i;}
  int dl=pc(used&L),n0=0,n1=0;for(M p:D){n0+=pc(p&L)==0;n1+=pc(p&L)==1;}
  int fl=pc(L&~used);bool bok=false;for(int b=0;b<=d/2;b++)if((bmask>>b&1)&&b<=d-k+dl&&b<=n0&&n0-b<=fl&&fl-(n0-b)<=n1){bok=true;break;}if(!bok){dead++;screened++;return false;}
  F.clear();for(M v=all&~used;v;v&=v-1)F.push_back(low(v));assert((int)F.size()==k);
  for(int i=0;i<k;i++){allowed[i].clear();for(int p:F)if(legalFree(i,p))allowed[i].push_back(p);if(allowed[i].empty()){dead++;return false;}}
  // All free labels must be used once. Exact bipartite matching.
  vector<int>match(n,-1);auto aug=[&](auto&&self,int i,M&seen)->bool{for(int p:allowed[i])if(!(seen&bit(p))){seen|=bit(p);if(match[p]<0||self(self,match[p],seen)){match[p]=i;return true;}}return false;};
  for(int i=0;i<k;i++){M seen=0;if(!aug(aug,i,seen)){dead++;screened++;return false;}}
  for(auto &v:loc)v.clear();for(int j=0;j<k;j++)for(int fj:allowed[j]){loc[fj].push_back({j,fj});for(M q=D[j];q;q&=q-1)loc[low(q)].push_back({j,fj});}
  vector<int>order(k);iota(order.begin(),order.end(),0);stable_sort(order.begin(),order.end(),[&](int i,int j){int a=0,b=0;for(M q=XR[i];q;q&=q-1)a+=loc[low(q)].size();for(M q=XR[j];q;q&=q-1)b+=loc[low(q)].size();return a<b;});
  for(int i:order)if(!makeOptions(i,true)){dead++;return false;}
  for(int i:order)if(!makeOptions(i)){dead++;return false;}
  vector<int>as(k,-1);vector<Forced>ls;return search((1<<k)-1,as,0,ls);
 }
 bool chooseDemands(int j,M rem,vector<int>&cs,int z,int dl){if(dl+min(pc(rem&L),2*((int)cs.size()-z))+suffixDL[j+1]<minDL)return false;if(z==(int)cs.size())return lines(j+1,dl);int i=cs[z];M A=rem&~XR[i];for(M a=A;a;a&=a-1)for(M b=a&(a-1);b;b&=b-1){D[i]=bit(low(a))|bit(low(b));if(chooseDemands(j,rem^D[i],cs,z+1,dl+pc(D[i]&L)))return true;}return false;}
 bool lines(int j,int dl){if(j==(int)X.size())return completeDemand();vector<int>cs;for(int i=0;i<k;i++)if(center[i]==j)cs.push_back(i);assert((int)cs.size()==wX[j]);return chooseDemands(j,pool[j],cs,0,dl);}
 bool centers(int i,vector<int>&w){if(i==k){for(int j=(int)X.size()-1;j>=0;j--){int z=pc(pool[j]&L);if(wX[j]==1)for(int r=0;r<k;r++)if(center[r]==j){z-=pc(pool[j]&L&XR[r]);break;}suffixDL[j]=suffixDL[j+1]+min(z,2*wX[j]);}return suffixDL[0]>=minDL&&lines(0,0);}for(int j=0;j<(int)X.size();j++)if(w[j]&&pc(XR[i]&X[j])==2){w[j]--;center[i]=j;if(centers(i+1,w))return true;w[j]++;}return false;}
 bool solve(){auto w=wX;return centers(0,w);}
};
int main(int argc,char**argv){ios::sync_with_stdio(false);cin.tie(nullptr);int k,d,np;cin>>k>>d>>np;vector<Prof>P(np);for(auto&p:P){cin>>p.a>>p.b>>p.q>>p.w0>>p.h>>p.Q>>p.S>>p.D>>p.nr>>p.np;p.ts.resize(p.h);for(auto&t:p.ts)cin>>t.r>>t.w>>t.z>>t.u>>t.v;p.patterns.assign(p.np,vector<int>(p.b));for(auto&z:p.patterns)for(int&i:z)cin>>i;p.roots.assign(p.nr,vector<M>(p.h+1));for(auto&R:p.roots)for(M&l:R)cin>>l;}
 int ii=argc>1?atoi(argv[1]):-1,start=argc>2?atoi(argv[2]):1,end=argc>3?atoi(argv[3]):1000000000;for(int i=0;i<np;i++){if(ii>=0&&i!=ii)continue;const Prof&p=P[i];int bm=0;if(np==1)bm=(1<<(d/2+1))-1;else for(auto &q:P)if(q.b<=d-k+p.D&&p.b<=d-k+q.D)bm|=1<<q.b;if(argc>4)bm=atoi(argv[4]);long long nodes=0,demands=0,options=0,dead=0,nr=0,screened=0;auto tm=chrono::steady_clock::now();for(int z=start-1;z<min(p.nr,end);z++){Kernel K(k,d,p,p.roots[z],bm);nr++;if(K.solve()){cout<<"SURVIVOR "<<i<<" "<<z+1;for(M t:K.Y)cout<<" "<<t;cout<<endl;return 2;}nodes+=K.nodes;demands+=K.demands;options+=K.options;dead+=K.dead;screened+=K.screened;if((z+1)%25==0)cout<<"progress "<<i<<" "<<z+1<<" demands "<<demands<<endl;}
 cout<<"profile "<<i<<" roots "<<nr<<" demands "<<demands<<" options "<<options<<" dead "<<dead<<" nodes "<<nodes<<" screened "<<screened<<" bmask "<<bm<<" sec "<<chrono::duration<double>(chrono::steady_clock::now()-tm).count()<<endl;}
}
