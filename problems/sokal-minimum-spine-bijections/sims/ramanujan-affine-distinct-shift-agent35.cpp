// Distinct-node shift repair, Agent35; constructor and bound from Agent5's pinned 6ca13f12654c3cab94cc8d13da5ca7ccb96e8ae3.
#include <map>
#include <set>
#include <gmpxx.h>
#include <vector>
#include <iostream>
#include <sstream>
#include <fstream>
#include <algorithm>
#include <cassert>
#include <functional>
#include <chrono>
#include <cstdlib>
using namespace std;using Z=mpz_class;using Vec=vector<Z>;
Z fact(int n){Z z;mpz_fac_ui(z.get_mpz_t(),n);return z;}
Z powui(const Z&a,unsigned long n){Z z;mpz_pow_ui(z.get_mpz_t(),a.get_mpz_t(),n);return z;}
Vec mul_lin(Vec a,const Z&c){Vec b(a.size()+1);for(int i=0;i<(int)a.size();i++){b[i]+=a[i]*c;b[i+1]+=a[i];}return b;}
Vec prod(const Vec&constants){Vec p(1,1);for(auto&c:constants)p=mul_lin(move(p),c);return p;}
Z at(const Vec&p,int i){return i<(int)p.size()?p[i]:Z(0);}
Z vand(const vector<int>&L,int skip=-1){Z v=1;for(int j=0;j<(int)L.size();j++)if(j!=skip)for(int i=0;i<j;i++)if(i!=skip)v*=L[j]-L[i];return v;}
struct Cut {
 int D;Z lowP,highP,highB;Vec highPpart;vector<Z>lowB;vector<Vec>lowBpart;vector<vector<Vec>>block;
};
struct Result{long tuples,coeffs,neg;vector<int>first;int xneg;size_t bits;};
struct Cert {
 int r,Q,l,h,maxe;vector<int>L;size_t bits;Z x,base,mask;Vec F;vector<Cut>cuts;
 // Absolute coefficient l1 bound: evaluate positive factor majorants at x=b_j=1.
 Z bound(){Z V=vand(L),FL=1;for(int m:L)FL*=fact(m);Z FH=fact(Q+1),DL=1;for(int m:L)DL*=Q+1-m;Z all=FL*powui(FH*DL,h)*V, b=0;
  for(int q=1;q<=Q;q++){
   for(int m:L)if(m>=q)b+=all/(m-q+1);b+=h*(all/(Q-q+2));
   for(int j=0;j<l;j++)if(L[j]>=q){Z v=vand(L,j)*fact(q-1)*fact(L[j]-q)*(FL/fact(L[j]));for(int i=0;i<l;i++)if(i!=j)v*=abs(q-L[i])+1;v*=powui(FH*(DL/(Q+1-L[j]))*(Q-q+2),h);b+=v;}
   Vec W;for(int v=Q-q;v<Q;v++)W.push_back(v+2);W.push_back(Q-q+2);for(int m:L)W.push_back(Q+1-m);int D=W.size();Z T=fact(Q-q+1),v=V*fact(q-1)*FL*powui(T,h);for(int m:L)v*=abs(q-m)+1;
   // At all ones, divided difference complement path sum.
   Vec dp(D);dp[0]=1;for(int j=0;j<h;j++){Vec next(D);for(int s=0;s<D;s++)if(dp[s]!=0){Z c=dp[s];for(int i=0;i<s;i++)c*=W[i];for(int t=s;t<D;t++){Z z=c;for(int i=t+1;i<D;i++)z*=W[i];next[t]+=z;}}dp.swap(next);}b+=v*dp[D-1];
  }return b;
 }
 Cert(int r_,int Q_,vector<int>L_):r(r_),Q(Q_),l(L_.size()),h(r-l),maxe(Q+l),L(move(L_)){assert(h>0&&l>=2);Z b=bound();bits=mpz_sizeinbase(b.get_mpz_t(),2)+1;x=Z(1)<<bits;base=x;int dx=h*Q+r;for(int m:L)dx+=m;for(int k=0;k<=dx;k++)mpz_setbit(mask.get_mpz_t(),bits*k+bits-1);Z V=vand(L),FL=1;Vec fl(l,1);for(int j=0;j<l;j++){for(int k=0;k<L[j];k++)fl[j]*=x+k;FL*=fl[j];}
  Vec fconst;for(int k=0;k<Q;k++)fconst.push_back(x+k);Vec dconst;for(int m:L)dconst.push_back(Q-m);Vec aconst=fconst;aconst.insert(aconst.end(),dconst.begin(),dconst.end());F=prod(aconst);
  for(int q=1;q<=Q;q++){Cut C;C.lowP=0;C.highP=V*FL;for(int j=0;j<l;j++)if(L[j]>=q)C.lowP+=V*(FL/(x+L[j]-q));Vec pp=aconst;pp.erase(pp.begin()+Q-q);C.highPpart=prod(pp);
   for(int j=0;j<l;j++)if(L[j]>=q){Z v=vand(L,j)*fact(q-1);if((l-1-j)%2)v=-v;for(int i=0;i<l;i++)if(i!=j)v*=fl[i]*(q-L[i]-x);for(int k=0;k<L[j]-q;k++)v*=x+k;C.lowB.push_back(v);Vec z=aconst;z.erase(z.begin()+Q+j);z.push_back(x+Q-q);C.lowBpart.push_back(prod(z));}
   C.highB=V*fact(q-1)*FL;for(int m:L)C.highB*=q-m-x;
   Vec w;for(int v=Q-q;v<Q;v++)w.push_back(x+v);w.push_back(x+Q-q);w.insert(w.end(),dconst.begin(),dconst.end());C.D=w.size();C.block.resize(C.D,vector<Vec>(C.D));Vec tconst(fconst.begin(),fconst.begin()+Q-q);
   for(int s=0;s<C.D;s++)for(int t=s;t<C.D;t++){Vec z=tconst;for(int a=0;a<C.D;a++)if(a<s||a>t)z.push_back(w[a]);C.block[s][t]=prod(z);}
   cuts.push_back(move(C));
  }
 }

 Vec unpack(Z w){Vec p;Z c;while(w!=0){mpz_fdiv_r_2exp(c.get_mpz_t(),w.get_mpz_t(),bits);mpz_fdiv_q_2exp(w.get_mpz_t(),w.get_mpz_t(),bits);if(mpz_tstbit(c.get_mpz_t(),bits-1)){c-=base;w+=1;}p.push_back(c);}return p;}
 struct State{Vec dd;Z ph;Vec bl;};
 vector<State> init(){vector<State> s;for(auto&C:cuts){State S;S.dd=Vec(C.D);S.dd[0]=1;S.ph=0;S.bl=Vec(C.lowB.size(),1);s.push_back(move(S));}return s;}
 vector<State> step(int v,const Z&fp,const vector<State>&dp){const Z&fv=F[v];vector<State> next;for(int q=0;q<Q;q++){auto&C=cuts[q];auto&S=dp[q];State T;T.dd=Vec(C.D);T.ph=S.ph*fv;if(v<(int)C.highPpart.size())T.ph+=fp*C.highPpart[v];T.bl=Vec(C.lowB.size());for(int k=0;k<(int)T.bl.size();k++)if(v<(int)C.lowBpart[k].size())T.bl[k]=S.bl[k]*C.lowBpart[k][v];for(int s=0;s<C.D;s++)if(S.dd[s]!=0)for(int t=s;t<C.D;t++){auto&z=C.block[s][t];if(v<(int)z.size())mpz_addmul(T.dd[t].get_mpz_t(),S.dd[s].get_mpz_t(),z[v].get_mpz_t());}next.push_back(move(T));}return next;}
 Z finish(int v,const Z&fp,const vector<State>&dp){const Z&fv=F[v];Z ff=fp*fv,N=0;for(int q=0;q<Q;q++){auto&C=cuts[q];auto&S=dp[q];N+=C.lowP*ff;Z ph=S.ph*fv;if(v<(int)C.highPpart.size())ph+=fp*C.highPpart[v];N+=C.highP*ph;for(int k=0;k<(int)C.lowB.size();k++)if(v<(int)C.lowBpart[k].size())N-=C.lowB[k]*S.bl[k]*C.lowBpart[k][v];Z u=0;for(int s=0;s<C.D;s++)if(S.dd[s]!=0){const auto&z=C.block[s][C.D-1];if(v<(int)z.size())mpz_addmul(u.get_mpz_t(),S.dd[s].get_mpz_t(),z[v].get_mpz_t());}N-=C.highB*u;}return N;}
 static Z choose(int n,int k){Z z;mpz_bin_uiui(z.get_mpz_t(),n,k);return z;}
 int run(){long tuples=0,coeffs=0,neg=0;vector<int>e(h);map<vector<int>,set<int>> rays;
  function<void(int,int,const Z&,const vector<State>&)> dfs=[&](int j,int mn,const Z&fp,const vector<State>&dp){for(int v=mn;v<=maxe;v++){e[j]=v;if(j==h-1){tuples++;Z packed=finish(v,fp,dp);if(packed>=0 && (packed&mask)==0)continue;auto p=unpack(packed);for(int k=0;k<(int)p.size();k++){if(p[k]!=0)coeffs++;if(p[k]<0){neg++;for(int i=0;i<h;i++){auto other=e;other.erase(other.begin()+i);rays[other].insert(k);}if(neg<=50){cout<<"negative x^"<<k<<" e=";for(int t:e)cout<<t<<",";cout<<" : "<<p[k]<<"\n";}}}}else{Z ff=fp*F[v];auto next=step(v,fp,dp);dfs(j+1,v,ff,next);}}};
  dfs(0,0,Z(1),init());cout<<"tuples="<<tuples<<" decoded_nonzero="<<coeffs<<" neg="<<neg<<" rays="<<rays.size()<<"\n";cout.flush();
  long checked=0,bad=0;for(auto&[other,ks]:rays){vector<Vec> ps;auto s=init();Z fp=1;for(int v:other){s=step(v,fp,s);fp*=F[v];}for(int v=0;v<=maxe;v++)ps.push_back(unpack(finish(v,fp,s)));for(int k:ks)for(int p=0;p<=maxe;p++){Z sum=0;for(int v=p;v<=maxe;v++)sum+=at(ps[v],k)*choose(v,p)*powui(Z(h-1),v-p);checked++;if(sum<0){bad++;cout<<"BAD shift x="<<k<<" p="<<p<<" other=";for(int v:other)cout<<v<<",";cout<<" value="<<sum<<"\n";}}}cout<<"shift="<<h-1<<" checked="<<checked<<" bad="<<bad<<"\n";return bad?1:0;
 }
};
int main(int argc,char**argv){assert(argc>=5);int r=atoi(argv[1]),Q=atoi(argv[2]);vector<int>L;for(int i=3;i<argc;i++)L.push_back(atoi(argv[i]));return Cert(r,Q,L).run();}
