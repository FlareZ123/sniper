#define main old_pure_main
#include "quartic_pure79.cpp"
#undef main
#include <chrono>
struct MinOrbit{
 FF& F;int q,S,n,D;vector<uint8_t> tr;vector<V> zs;V order;
 vector<int> rid;V reps;vector<int> scalarNorm;L tests=0,all=0;
 MinOrbit(FF& f):F(f),q(f.q),S(f.S),n(f.n),D(f.D),tr(2*S),zs(D),order(D),rid(F.pw[7],-1),scalarNorm(F.pw[7]){
  int basisTr[8];for(int i=0;i<8;i++){int z=0,j=F.lg[F.pw[i]];for(int k=0;k<8;k++){z=F.add(z,F.ex[j]);j=(L)j*q%F.M;}assert(z<q);basisTr[i]=z;}
  vector<int> low(F.H),high(F.H);for(int a=0;a<F.H;a++){int x=a;for(int i=0;i<4;i++){low[a]=F.ad[low[a]][F.ml[x%q][basisTr[i]]];high[a]=F.ad[high[a]][F.ml[x%q][basisTr[i+4]]];x/=q;}}
  for(int j=0;j<S;j++){int x=F.ex[j];if(F.ad[low[x%F.H]][high[x/F.H]]==0){tr[j]=tr[j+S]=1;zs[j%D].push_back(j);}}
  iota(order.begin(),order.end(),0);sort(order.begin(),order.end(),[&](U a,U b){return zs[a].size()<zs[b].size();});cout<<"trace minimum "<<zs[order[0]].size()<<endl;
  assert(test(q,0));cout<<"rank2 witness PASS"<<endl;
  for(int a=1;a<F.pw[7];a++){int b=a;while(b%q==0)b/=q;int norm=F.prod(F.iv[b%q],q*a)/q;scalarNorm[a]=norm;}
  for(int a=1;a<F.pw[7];a++)if(scalarNorm[a]==a&&rid[a]<0){int id=reps.size(),u=q*a;reps.push_back(u);int x=u;do{assign(x,id);for(int t=0;t<q;t++){int y=F.add(x,t);assert(y);assign(F.ex[(F.M-F.lg[y])%F.M],id);}x=F.frob(x,F.p);}while(x!=u);}
  for(int a=1;a<F.pw[7];a++){assert(rid[scalarNorm[a]]>=0);rid[a]=rid[scalarNorm[a]];}
  cout<<"rank2 scale-Frobenius orbits "<<reps.size()<<endl;
 }
 void assign(int u,int id){int v=scalarNorm[u/q];assert(v);assert(rid[v]<0||rid[v]==id);rid[v]=id;}
 bool test(int u,int v)const{int a=F.lg[u]%S,b=v?F.lg[v]%S:0;const uint8_t*A=tr.data()+a,*B=tr.data()+b;for(U d:order){bool hit=false;for(U j:zs[d])if(A[j]&B[j]){hit=true;break;}if(!hit)return false;}return true;}
 bool run(){vector<V> vs(8);for(int i=1;i<8;i++){for(int x=1;x<F.pw[6];x++){int t=x;while(t%q==0)t/=q;if(t%q!=1)continue;int v=0,t0=x;for(int j=1;j<8;j++)if(j!=i){v+=F.pw[j]*(t0%q);t0/=q;}vs[i].push_back(v);}assert(vs[i].size()==(F.pw[6]-1)/(q-1));}
  for(int i=0;i<(int)reps.size();i++){int u=reps[i],piv=1;while((u/F.pw[piv])%q==0)piv++;int invlogs[9];for(int a=0;a<q;a++)invlogs[a]=(F.M-F.lg[F.add(u,a)])%F.M;
   for(int v:vs[piv]){all++;if(rid[v/q]<i)continue;bool ok=true;for(int t=1;t<q;t++)if(rid[F.add(u,F.prod(t,v))/q]<i){ok=false;break;}if(!ok)continue;
    int vlog[9];for(int b=0;b<q;b++)vlog[b]=F.lg[F.add(v,b)];
    for(int a=0;a<q&&ok;a++)for(int b=0;b<q;b++){int j=invlogs[a]+vlog[b];if(j>=F.M)j-=F.M;int z=F.ex[j]/q;assert(z);if(rid[z]<i){ok=false;break;}}
    if(!ok)continue;tests++;if(test(u,v)){cout<<"COVER q "<<q<<" u="<<u<<" v="<<v<<" tests="<<tests<<" rank2_orbit="<<i<<endl;return true;}
   }
   if(i%100==0)cout<<"orbit "<<i<<"/"<<reps.size()<<" tested="<<tests<<" total="<<all<<endl;
  }
  assert(all==(L)reps.size()*(F.pw[6]-1)/(q-1));cout<<"NO PURE COVER q="<<q<<" tested="<<tests<<" all="<<all<<endl;return false;
 }
};
int main(int argc,char**argv){int q=argc>1?atoi(argv[1]):9;FF F(q);MinOrbit A(F);A.run();return 0;}
