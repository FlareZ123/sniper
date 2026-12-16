#define main classII76_unused_main
#include "classII76.cpp"
#undef main

// Batch all k for a fixed theta (Q=q^3<=64), mark ratio/quotient masks,
// then intersect masks on each canonical class-III quotient line.
struct QLine{uint16_t u,v,w[3];};
int main(int argc,char**argv){
 int q=argc>1?atoi(argv[1]):3;assert(q==3||q==4);Fld F(q);int Q=F.Q,K=F.K,p=q==4?2:q,P=(K-1)/(q-1);uint64_t ALL=Q==64?~0ULL:(1ULL<<Q)-1;
 vector<int> H,Hpr,X,T(Q);for(int x=0;x<Q;++x){T[x]=F.trace(x);if(!T[x]){H.push_back(x);if(x&&F.projE(x)==x)Hpr.push_back(x);}if(x&&F.projE(x)==x)X.push_back(x);}
 assert((int)H.size()==q*q&&(int)Hpr.size()==q+1&&(int)X.size()==q*q+q+1);
 vector<int> fac;int tmp=K-1;for(int d=2;d*d<=tmp;++d)if(tmp%d==0){fac.push_back(d);while(tmp%d==0)tmp/=d;}if(tmp>1)fac.push_back(tmp);
 int g=2;for(;g<K;++g){bool ok=true;for(int d:fac)if(F.KP(g,(K-1)/d)==1){ok=false;break;}if(ok)break;}assert(g<K);
 vector<int> lg(K,-1),pw(K-1);int a=1;for(int i=0;i<K-1;++i){assert(lg[a]==-1);lg[a]=i%P;pw[i]=a;a=F.KM(a,g);}assert(a==1);for(int x=1;x<K;++x)assert(lg[x]>=0);
 cerr<<"primitive="<<g<<" projective modulus="<<P<<"\n";
 int lift1=0;for(int x=0;x<Q;++x)if(T[x]==1){lift1=x;break;}assert(lift1);
 int V=q*Q*Q;vector<int> qproj(V),qid(V,-1),pr,repLift;
 auto qmul=[&](int a,int s){return F.FM(a%q,s)+q*(F.EM(a/q%Q,s)+Q*F.EM(a/q/Q,s));};
 auto qadd=[&](int a,int b){return F.FA(a%q,b%q)+q*(F.EA(a/q%Q,b/q%Q)+Q*F.EA(a/q/Q,b/q/Q));};
 for(int x=1;x<V;++x){int y=x;while(y%q==0)y/=q;qproj[x]=qmul(x,F.fi[y%q]);if(qproj[x]==x){qid[x]=pr.size();pr.push_back(x);repLift.push_back(F.EM(x%q,lift1)+Q*(x/q%Q)+Q*Q*(x/q/Q));}}
 assert((int)pr.size()==(V-1)/(q-1));int N=pr.size(),baseId=qid[1];assert(baseId>=0);
 vector<int> qidK(K,-1);for(int x=0;x<K;++x){int z=T[x%Q]+q*(x/Q%Q+Q*(x/Q/Q));if(z)qidK[x]=qid[qproj[z]];}
 vector<array<int,5>> postings(P);for(int r=0;r<P;++r)for(int j=0;j<(int)Hpr.size();++j){int idx=lg[Hpr[j]]+r;if(idx>=P)idx-=P;postings[r][j]=qidK[pw[idx]];}
 // Every canonical quotient line has q+1 distinct projective points.
 // Enumerate by its two smallest indices; enforce E-independent image in K/E.
 vector<QLine> lines;for(int i=0;i<N;++i)if(i!=baseId){int u=pr[i],u1=u/q%Q,u2=u/q/Q;for(int j=i+1;j<N;++j)if(j!=baseId){int v=pr[j],v1=v/q%Q,v2=v/q/Q;if(F.EM(u1,v2)==F.EM(u2,v1))continue;QLine l{(uint16_t)i,(uint16_t)j,{0,0,0}};bool ok=true;for(int s=1;s<q;++s){int w=qid[qproj[qadd(u,qmul(v,s))]];if(w<j){ok=false;break;}l.w[s-1]=w;}if(ok)lines.push_back(l);}}
 long long gauss=(1LL*q*q*q*q*q*q-1)*(1LL*q*q*q*q*q-1)/((q*q-1)*(q-1));long long expected=q*q*(gauss-1LL*(Q+1)*(q*q+q+1));assert((long long)lines.size()==expected);cerr<<"quotient points="<<N<<" canonical class-III lines="<<lines.size()<<"\n";
 // Precompute literal logs for every lift of every quotient point.
 vector<array<int,16>> liftLogs(N);for(int i=0;i<N;++i)if(i!=baseId)for(int h=0;h<(int)H.size();++h){int x=F.KA(repLift[i],H[h]);assert(x);liftLogs[i][h]=lg[x];}
 assert(gcd(q-2,Q-1)==1);vector<int> theta;vector<char> seen(K);for(int th=Q;th<K;++th)if(!seen[th]){theta.push_back(th);int z=th;do{seen[z]=1;z=F.KP(z,p);}while(z!=th);}for(int th=Q;th<K;++th)assert(seen[th]);
 cerr<<"theta orbits="<<theta.size()<<"\n";
 int begin=argc>2?atoi(argv[2]):0,end=argc>3?min((int)theta.size(),begin+atoi(argv[3])):theta.size();
 vector<uint64_t> ratioK(P),badK(N),good(N);long long Bcases=0,ratioVisits=0,marks=0,allowedSum=0,goodU=0,liveLines=0,fullLiftTests=0,witnesses=0;int maxAllowed=0;
 vector<int> coreQ(Q);for(int x=0;x<Q;++x)coreQ[x]=F.EP(x,q);
 for(int it=begin;it<end;++it){int th=theta[it],th2=F.KM(th,th);vector<int> core(Q);for(int x=0;x<Q;++x)core[x]=F.KA(coreQ[x],F.mulE(th,x));
  fill(ratioK.begin(),ratioK.end(),0);fill(badK.begin(),badK.end(),0);
  vector<int> logs;for(int x:X)logs.push_back(lg[core[x]]);int coreN=logs.size();logs.resize(coreN+Q);
  for(int k=0;k<Q;++k){++Bcases;int v0=F.KA(th2,k);for(int x=0;x<Q;++x)logs[coreN+x]=lg[F.KA(v0,core[x])];assert(all_of(logs.begin(),logs.end(),[](int a){return a>=0;}));uint64_t bit=1ULL<<k;
   auto mark=[&](int r){if(ratioK[r]&bit)return;ratioK[r]|=bit;++ratioVisits;for(int j=0;j<(int)Hpr.size();++j){int z=postings[r][j];if(z>=0){++marks;badK[z]|=bit;}}};
   for(int i=0;i<(int)logs.size();++i)for(int j=0;j<i;++j){int r=logs[i]-logs[j];if(r<0)r+=P;assert(r);mark(r);mark(P-r);}
  }
  for(int i=0;i<N;++i){good[i]=i==baseId?0:(ALL&~badK[i]);allowedSum+=__builtin_popcountll(good[i]);}
  // Mask AND computes the simultaneous H/outer compatibility of the whole quotient line.
  for(const QLine &l:lines){uint64_t alive=good[l.u]&good[l.v]&good[l.w[0]]&good[l.w[1]];if(q==4)alive&=good[l.w[2]];if(!alive)continue;++liveLines;goodU+=__builtin_popcountll(alive);
   // All lift/lift pairs on disjoint collision planes. Remove exactly their forbidden k's.
   auto &ul=liftLogs[l.u],&vl=liftLogs[l.v];for(int i=0;i<(int)H.size()&&alive;++i)for(int j=0;j<(int)H.size()&&alive;++j){++fullLiftTests;int r=ul[i]-vl[j];if(r<0)r+=P;alive&=~ratioK[r];}
   while(alive){int k=__builtin_ctzll(alive);alive&=alive-1;++witnesses;cout<<"WITNESS theta="<<th<<" k="<<k<<" u="<<repLift[l.u]<<" v="<<repLift[l.v]<<"\n";}
  }
  if((it-begin)%100==0||it+1==end)cerr<<"theta="<<it+1<<" Bcases="<<Bcases<<" goodU="<<goodU<<" witnesses="<<witnesses<<"\n";
 }
 cout<<"q="<<q<<" range="<<begin<<","<<end<<" theta="<<theta.size()<<" Bcases="<<Bcases<<" classIII_lines="<<lines.size()<<" ratios="<<ratioVisits<<" marks="<<marks<<" allowedSum="<<allowedSum<<" liveLines="<<liveLines<<" goodU="<<goodU<<" fullLiftTests="<<fullLiftTests<<" witnesses="<<witnesses<<"\n";
}
