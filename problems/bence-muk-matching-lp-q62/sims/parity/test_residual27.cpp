#define main parity36_main
#include "parity_couple36.cpp"
#undef main
#include "density27.hpp"
#include <random>
TI meta(U a){TI v;int p=0,j=0;for(int t=0;t<M;t++){p+=a>>t&1;v.pref[t]=p;v.run[t]=255;}for(int t=0;t<M;){if(!(a>>t&1)){t++;continue;}int l=t;while(t<M&&(a>>t&1))t++;int rr=t;if(rr==M)break;int len=rr-l+1;for(int u=l;u<rr;u++){v.run[u]=j;v.before[u]=u-l+1;v.len[u]=len;}j++;}return v;}
int main(int argc,char**argv){int r=argc>1?atoi(argv[1]):5;prepare(r);vector<vector<U>>S(NS),E(NY);vector<U> sm;for(U a=(1u<<K)-1;a<=ALL;a=nextm(a)){S[floorid[rankm(a)]].push_back(a);sm.push_back(a);}for(auto e:outs)E[e.t].push_back(e.e);vector<U>bs;for(U b=(1u<<K)-1;b<(1u<<(2*R));b=nextm(b))bs.push_back(b);vector<TI>ei;for(auto e:ys)ei.push_back(meta(e));mt19937 rng(270091);int tests=0,partial=0,full=0;
 for(int it=0;it<5000;it++){
  U a=sm[rng()%sm.size()];int e=rng()%NY,b=rng()%NS;
  if(it%2){U c=ALL^a,u=_pdep_u32(bs[rng()%bs.size()],c),v=c^u;v^=1u<<(31-__builtin_clz(v));U z=rnd(v,rng()%2);if(!z||!allowed(z))continue;e=yid[rankm(z)];b=(rng()%2?floorid:ceilid)[rankm(u)];}
  int we=E[e].size(),wb=S[b].size();assert(we==wy[e]&&wb==weight[b]);auto blocks=hd27::conditionalInfo(a,ei[e],info[b]);
  int ds=rng()%1001,g=rng()%1001;vector<int>d(wb),y(we,g);for(int&v:d)v=rng()%1001;vector<vector<int>> edges(we);
  for(int i=0;i<we;i++){for(int j=0;j<wb;j++)if(mv(E[e][i],a,S[b][j])){edges[i].push_back(j);y[i]=min(y[i],ds+d[j]);}y[i]=rng()%(y[i]+1);}
  I sy=accumulate(y.begin(),y.end(),I(0)),sb=accumulate(d.begin(),d.end(),I(0));
  for(auto [p,q]:blocks){int A=q*we,B=p*wb,F=0;for(auto [u,v]:blocks)F+=min(q*u,p*v);assert(F>0&&F<=A&&F<=B);
    int src=we+wb,sink=src+1;hd27::Flow f(sink+1);for(int i=0;i<we;i++){f.add(src,i,q);for(int j:edges[i])f.add(i,we+j,A+B+1);}for(int j=0;j<wb;j++)f.add(we+j,sink,p);assert(f.maxflow(src,sink)==F);
    const int Q=64;int cy=(Q*A+F-1)/F,cg=cy-Q,cb=(Q*B+F-1)/F;
    assert(I(cy)*sy*wb-I(cg)*g*we*wb<=I(Q)*ds*we*wb+I(cb)*sb*we);
    partial+=F<A;full+=F==A;tests++;
  }
 }
 cout<<"REVERSE residual exact breakpoint checks "<<tests<<" partial "<<partial<<" full "<<full<<"\n";
}
