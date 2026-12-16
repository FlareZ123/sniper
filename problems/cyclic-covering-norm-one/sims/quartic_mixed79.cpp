#define main pure_main
#include "quartic_pure79.cpp"
#undef main
#include <set>
struct Trace {
 FF& F;int q,S,n;vector<uint8_t> tr;V ratios;
 Trace(FF& f):F(f),q(f.q),S(f.S),n(f.n),tr(2*S){
  int basisTr[8];for(int i=0;i<8;i++){int z=0,j=F.lg[F.pw[i]];for(int k=0;k<8;k++){z=F.add(z,F.ex[j]);j=(L)j*q%F.M;}assert(z<q);basisTr[i]=z;}
  vector<int> low(F.H),high(F.H);for(int a=0;a<F.H;a++){int x=a;for(int i=0;i<4;i++){low[a]=F.ad[low[a]][F.ml[x%q][basisTr[i]]];high[a]=F.ad[high[a]][F.ml[x%q][basisTr[i+4]]];x/=q;}}
  for(int j=0;j<S;j++){int x=F.ex[j];tr[j]=tr[j+S]=F.ad[low[x%F.H]][high[x/F.H]]==0;}
  for(int u=1;u<F.pw[7];u++){int v=u;while(v%q==0)v/=q;if(v%q==1)ratios.push_back(F.lg[q*u]%S);}
  assert(ratios.size()==(F.pw[7]-1)/(q-1));cout<<"ratio classes "<<ratios.size()<<endl;
 }
 struct Patterns{int l,d;vector<V> z;V order;};
 Patterns patterns(int l){Patterns P{l,S/l,vector<V>(S/l),V(S/l)};for(int j=0;j<S;j++)if(tr[j])P.z[j%P.d].push_back(j/P.d);iota(P.order.begin(),P.order.end(),0);sort(P.order.begin(),P.order.end(),[&](U a,U b){return P.z[a].size()<P.z[b].size();});cout<<"order "<<l<<" min scalar zeros "<<P.z[P.order[0]].size()<<" coset "<<P.order[0]<<endl;return P;}
 bool mixed(Patterns&A,Patterns&B,int t){
  int g=gcd(t,n),l=n/g;assert(A.l==n&&B.l==l);int u=t/g;V pre(l);for(int j=0;j<l;j++)pre[(L)u*j%l]=j;
  V remain=ratios;vector<int> cnt(n);vector<uint8_t> bm(n);int checks=0,cand=0,maxdepth=0;set<V> used;
  for(int h=0;h<(int)max(A.order.size(),B.order.size())&&!remain.empty();h++){
   if(h>=128){cout<<"FAIL t="<<t<<" remain="<<remain.size()<<" checks="<<checks<<" candidates="<<cand<<endl;return false;}
   for(int i=0;i<=h&&!remain.empty();i++)for(int sw=0;sw<2&&!remain.empty();sw++){
    if(sw&&i==h)continue;int ia=sw?h:i,ib=sw?i:h;if(ia>=A.order.size()||ib>=B.order.size())continue;U da=A.order[ia],db=B.order[ib];auto &aa=A.z[da];auto &bb=B.z[db];
    V b;for(U v:bb)for(int j=0;j<g;j++)b.push_back(pre[v]+j*l);fill(bm.begin(),bm.end(),0);for(U v:b)bm[v]=1;
    fill(cnt.begin(),cnt.end(),0);for(U x:aa)for(U y:b){int s=(int)x-(int)y;if(s<0)s+=n;cnt[s]++;}checks++;
    for(int s=0;s<n&&!remain.empty();s++)if(cnt[s]<=q-2){V J;for(U x:aa){int y=(int)x-s;if(y<0)y+=n;if(bm[y])J.push_back(da+A.d*x);}assert(J.size()==cnt[s]);sort(J.begin(),J.end());if(!used.insert(J).second)continue;cand++;maxdepth=max(maxdepth,h);size_t pos=0;for(U a:remain){bool bad=false;const uint8_t*tt=tr.data()+a;for(U j:J)if(tt[j]){bad=true;break;}if(bad)remain[pos++]=a;}remain.resize(pos);}
   }
  }
  cout<<"t="<<t<<" remain="<<remain.size()<<" checks="<<checks<<" candidates="<<cand<<" maxdepth="<<maxdepth<<endl;return remain.empty();
 }
 bool pure2(Patterns&P){
  int tests=0;for(U a:ratios){bool ok=true;const uint8_t*tt=tr.data()+a;for(U d:P.order){bool hit=false;for(U j:P.z[d])if(tt[d+P.d*j]){hit=true;break;}if(!hit){ok=false;break;}}tests++;if(ok){cout<<"RANK2 COVER order="<<P.l<<" a_exp="<<a<<endl;return true;}}
  cout<<"NO RANK2 COVER order="<<P.l<<" classes="<<tests<<endl;return false;
 }
};
int main(int argc,char**argv){int q=argc>1?atoi(argv[1]):7;FF F(q);Trace T(F);auto A=T.patterns(F.n);if(q==9){auto B=T.patterns(17),C=T.patterns(193);if(!B.z[B.order[0]].empty())T.pure2(B);if(!C.z[C.order[0]].empty())T.pure2(C);if(argc>2&&string(argv[2])=="small")return 0;}
 vector<char> seen(F.n);int pass=0,fail=0;for(int t=1;t<F.n;t++){if(seen[t])continue;int u=t;do{seen[u]=1;u=(long long)u*F.p%F.n;}while(u!=t);int l=F.n/gcd(t,F.n);bool ok;if(l==F.n)ok=T.mixed(A,A,t);else{auto B=T.patterns(l);if(B.z[B.order[0]].empty()){cout<<"t="<<t<<" zero pattern excludes scalar component\n";ok=true;}else ok=T.mixed(A,B,t);}if(ok)pass++;else fail++;}
 cout<<"SUMMARY q="<<q<<" pass="<<pass<<" fail="<<fail<<endl;return 0;}
