// Exact exterior common-point census: identically singular core trace plane.
// This includes the u=0 family of the distinguished pencil theorem.
#define main special_common_unused_main
#include "special_common_orbit20.cpp"
#undef main
#include <bitset>
struct HCase {
 uint8_t h0,h1,h2,i0,i1,i2;
 uint32_t phases;
 array<uint16_t,125> T;
};
vector<HCase> cases;
vector<pair<uint8_t,uint8_t>> coreplanes;
long long templateCount=0,coreExcluded=0,phaseExcluded=0,monomialExcluded=0;
int pindex[Q];
Pt S0(int x){return {p5[x],x};}
void makecases(){
 int sd[Q+1]={};Pt sv[Q+1];fill(pindex,pindex+Q,-1);for(int i=0;i<31;i++){int x=P[i];pindex[x]=i;Pt s=S0(x);int k=dir(s);sd[k]=1;sv[k]=s;}
 for(auto [i,j]:planes)if(i<31&&j<31)coreplanes.emplace_back(i,j);assert(coreplanes.size()==31);
 int nh=0;for(int h0=0;h0<=1;h0++)for(int h1=0;h1<Q;h1++)for(int h2=0;h2<Q;h2++){
  if(!h0&&h1!=1)continue;int det=ad[mu[h0][h2]][ne[mu[h1][h1]]];if(!det)continue;nh++;
  // J=(h1,h2;-h0,-h1) in the canonical graph basis (1,zeta).
  if((!h2&&!h0)||!h1){monomialExcluded+=31;continue;}
  HCase H{};H.h0=h0;H.h1=h1;H.h2=h2;H.i0=mu[h2][iv[det]];H.i1=mu[ne[h1]][iv[det]];H.i2=mu[h0][iv[det]];
  for(int x=0;x<Q;x++){Pt s=S0(x);int u=ad[mu[h1][s.u]][mu[h2][s.v]],v=ne[ad[mu[h0][s.u]][mu[h1][s.v]]];H.T[x]=u+Q*v;assert((x==0)==(H.T[x]==0));}
  uint32_t seen=0;bool good=true;for(int y:P){int w=H.T[y];Pt t={w%Q,w/Q};int k=dir(t);if(!sd[k])continue;Pt s=sv[k];int lam=pn[t.v?mu[s.v][iv[t.v]]:mu[s.u][iv[t.u]]];int i=pindex[lam];assert(i>=0);uint32_t m=1u<<i;if(seen&m){good=false;break;}seen|=m;}
  if(!good){coreExcluded+=31;continue;}
  H.phases=0x7fffffffu^seen;phaseExcluded+=__builtin_popcount(seen);templateCount+=__builtin_popcount(H.phases);cases.push_back(H);
 }
 assert(nh==15625&&templateCount+coreExcluded+phaseExcluded+monomialExcluded==15625LL*31);
 cout<<"GRAM cases="<<nh<<" retained="<<cases.size()<<" core_excluded="<<coreExcluded<<" common_core_excluded="<<phaseExcluded<<" prior_monomial_excluded="<<monomialExcluded<<" templates="<<templateCount<<endl;
}
struct ExtStats{long long theta=0,templates=0,coreLive=0,phaseLive=0,full=0,visits=0,wins=0;};
struct ExtWork{int wlog[Q2],olog[Q2],Alog[125][156];array<bitset<ORBS+1>,125> mark;ExtStats st;};
int addW(int a,int b){return ad[a%Q][b%Q]+Q*ad[a/Q][b/Q];}
int scaleW(int a,int k){return mu[a%Q][k]+Q*mu[a/Q][k];}
void extsearch(int z,ExtWork& w){
 int zq=powK(z,125),zqq=powK(zq,125),t2=addK(addK(z,zq),zqq),t1=scK(addK(addK(mulK(z,zq),mulK(z,zqq)),mulK(zq,zqq)),4),t0=mulK(mulK(z,zq),zqq);assert(t0<Q&&t1<Q&&t2<Q);
 int z2=mulK(z,z),zv[Q];for(int v=0;v<Q;v++)zv[v]=scK(z,v);
 for(int v=0;v<Q;v++)for(int u=0;u<Q;u++){int i=u+Q*v,b=addK(u,zv[v]);w.wlog[i]=logs[b];w.olog[i]=logs[addK(b,z2)];assert(w.olog[i]>=0);}
 // Every possible A outer coset, in the unshifted zeta^2 basis.
 for(int g=0;g<Q;g++){auto& m=w.mark[g];m.reset();auto al=w.Alog[g];for(int i=0;i<31;i++){int x=P[i];al[i]=w.wlog[p5[x]+Q*x];}for(int x=0;x<Q;x++)al[31+x]=w.olog[ad[p5[x]][g]+Q*x];for(auto [i,j]:planes){int d=diff(al[i],al[j]);assert(d);m.set(orb[d]);}}
 w.st.templates+=templateCount;
 for(const auto& H:cases){int h0=H.h0,h1=H.h1,h2=H.h2;int c0=ne[h2],c1=ne[ad[ad[mu[h0][t0]][mu[h1][t1]]][mu[h2][t2]]];int s=ad[mu[H.i0][c0]][mu[H.i1][c1]],r=ad[mu[H.i1][c0]][mu[H.i2][c1]];
  assert(ad[ad[mu[h0][s]][mu[h1][r]]][h2]==0);
  int g=ad[s][ne[p5[r]]],alpha=s+Q*r,alog=w.olog[alpha];auto& m=w.mark[g];
  int tl[31];for(int i=0;i<31;i++)tl[i]=w.wlog[H.T[P[i]]];bool good=true;for(auto [i,j]:coreplanes){w.st.visits++;if(m[orb[diff(tl[i],tl[j])]]){good=false;break;}}
  if(!good)continue;w.st.coreLive+=__builtin_popcount(H.phases);
  for(uint32_t bits=H.phases;bits;bits&=bits-1){int k=P[__builtin_ctz(bits)],kl=logs[k],bcl[31];bool pass=true;
   // All planes joining alpha to a core point are necessary tests.
   for(int i=0;i<31;i++){int l=tl[i]+kl;if(l>=M)l-=M;bcl[i]=l;w.st.visits++;if(m[orb[diff(alog,l)]]){pass=false;break;}}if(!pass)continue;w.st.phaseLive++;w.st.full++;
   int bo[125];fill(bo,bo+125,-1);bo[0]=alog;auto bl=[&](int i){if(i<31)return bcl[i];int y=i-31;if(bo[y]<0)bo[y]=w.olog[addW(alpha,scaleW(H.T[y],k))];return bo[y];};
   for(auto [i,j]:planes){if(j<31||j==31)continue;int d=diff(bl(i),bl(j));assert(d);w.st.visits++;if(m[orb[d]]){pass=false;break;}}
   if(pass){vector<int> products;for(int i=0;i<156;i++)for(int j=0;j<156;j++){int d=w.Alog[g][i]+bl(j);if(d>=M)d-=M;products.push_back(d);}sort(products.begin(),products.end());assert(adjacent_find(products.begin(),products.end())==products.end());w.st.wins++;
#pragma omp critical
    {cout<<"WITNESS z="<<z<<" alpha(s,r)="<<s<<","<<r<<" H="<<h0<<","<<h1<<","<<h2<<" k="<<k<<endl;}}
  }
 }
 w.st.theta++;
}
int main(int argc,char**argv){int start=argc>1?stoi(argv[1]):0,count=argc>2?stoi(argv[2]):100,threads=argc>3?stoi(argv[3]):2;assert(start>=0&&count>=0&&start+count<=217000&&threads>=1);init();orbit_tables();makecases();auto zz=orbits();omp_set_num_threads(threads);vector<ExtWork> workers(threads);auto begin=chrono::steady_clock::now();int done=0;
#pragma omp parallel for schedule(dynamic,8)
 for(int i=start;i<start+count;i++){auto& w=workers[omp_get_thread_num()];extsearch(zz[i],w);int n;
#pragma omp atomic capture
  n=++done;if(n%1000==0){
#pragma omp critical
   {cout<<"progress "<<n<<"/"<<count<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-begin).count()<<endl;}}}
 ExtStats s;for(auto& w:workers){s.theta+=w.st.theta;s.templates+=w.st.templates;s.coreLive+=w.st.coreLive;s.phaseLive+=w.st.phaseLive;s.full+=w.st.full;s.visits+=w.st.visits;s.wins+=w.st.wins;}assert(s.theta==count&&s.templates==templateCount*count&&s.phaseLive==s.full);cout<<"TOTAL start="<<start<<" theta="<<s.theta<<" templates="<<s.templates<<" coreLive="<<s.coreLive<<" phaseLive="<<s.phaseLive<<" full="<<s.full<<" visits="<<s.visits<<" wins="<<s.wins<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-begin).count()<<endl;}
