// Symmetric high-node divided-difference certificate, with proper derivative
// and lazy reconstruction of coefficientwise nonnegative one-low cuts.
#include <gmpxx.h>
#include <vector>
#include <iostream>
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
struct Result{long tuples,coeffs,neg,repairs;vector<int>first;int xneg;size_t bits;};
struct Cert {
 int r,Q,l,h,maxe;vector<int>L;size_t bits;Z x,base,mask;Vec F,properHigh;Z proper;vector<Cut>cuts,omitted;
 // Absolute coefficient l1 bound: evaluate positive factor majorants at x=b_j=1.
 Z bound(){Z V=vand(L),FL=1;for(int m:L)FL*=fact(m);Z FH=fact(Q+1),DL=1;for(int m:L)DL*=Q+1-m;Z all=FL*powui(FH*DL,h)*V, b=0;
  for(int q=1;q<=Q;q++){
   for(int m:L)if(m>=q)b+=all/(m-q+1);b+=h*(all/(Q-q+2));
   for(int j=0;j<l;j++)if(L[j]>=q){Z v=vand(L,j)*fact(q-1)*fact(L[j]-q)*(FL/fact(L[j]));for(int i=0;i<l;i++)if(i!=j)v*=abs(q-L[i])+1;v*=powui(FH*(DL/(Q+1-L[j]))*(Q-q+2),h);b+=v;}
   Vec W;for(int v=Q-q;v<Q;v++)W.push_back(v+2);W.push_back(Q-q+2);for(int m:L)W.push_back(Q+1-m);int D=W.size();Z T=fact(Q-q+1),v=V*fact(q-1)*FL*powui(T,h);for(int m:L)v*=abs(q-m)+1;
   // At all ones, divided difference complement path sum.
   Vec dp(D);dp[0]=1;for(int j=0;j<h;j++){Vec next(D);for(int s=0;s<D;s++)if(dp[s]!=0){Z c=dp[s];for(int i=0;i<s;i++)c*=W[i];for(int t=s;t<D;t++){Z z=c;for(int i=t+1;i<D;i++)z*=W[i];next[t]+=z;}}dp.swap(next);}b+=v*dp[D-1];
  }int budget=r*(r-1)/2+h*Q;for(int m:L)budget+=m;return b+all*budget;
 }
 Cert(int r_,int Q_,vector<int>L_):r(r_),Q(Q_),l(L_.size()),h(r-l),maxe(Q+l),L(move(L_)){assert(h>0&&l>=2);Z b=bound();bits=mpz_sizeinbase(b.get_mpz_t(),2)+1;x=Z(1)<<bits;base=x;int maxx=0;for(int m:L)maxx+=m;maxx+=Q*h;for(int k=0;k<=maxx+l+r;k++)mpz_setbit(mask.get_mpz_t(),bits*k+bits-1);Z V=vand(L),FL=1;Vec fl(l,1);for(int j=0;j<l;j++){for(int k=0;k<L[j];k++)fl[j]*=x+k;FL*=fl[j];}
  Vec fconst;for(int k=0;k<Q;k++)fconst.push_back(x+k);Vec dconst;for(int m:L)dconst.push_back(Q-m);Vec aconst=fconst;aconst.insert(aconst.end(),dconst.begin(),dconst.end());F=prod(aconst);proper=V*FL*r*(r-1)/2;
  for(int m:L)for(int k=1;k<m;k++)proper+=k*V*(FL/(x+k));
  properHigh=Vec(maxe+1);for(int k=0;k<Q;k++){Vec a=aconst;a.erase(a.begin()+k);Vec p=mul_lin(prod(a),Z(k));for(int e=0;e<(int)p.size();e++)properHigh[e]+=p[e];}
  for(int q=1;q<=Q;q++){Cut C;C.lowP=0;C.highP=V*FL;for(int j=0;j<l;j++)if(L[j]>=q)C.lowP+=V*(FL/(x+L[j]-q));Vec pp=aconst;pp.erase(pp.begin()+Q-q);C.highPpart=prod(pp);
   for(int j=0;j<l;j++)if(L[j]>=q){Z v=vand(L,j)*fact(q-1);if((l-1-j)%2)v=-v;for(int i=0;i<l;i++)if(i!=j)v*=fl[i]*(q-L[i]-x);for(int k=0;k<L[j]-q;k++)v*=x+k;C.lowB.push_back(v);Vec z=aconst;z.erase(z.begin()+Q+j);z.push_back(x+Q-q);C.lowBpart.push_back(prod(z));}
   C.highB=V*fact(q-1)*FL;for(int m:L)C.highB*=q-m-x;
   Vec w;for(int v=Q-q;v<Q;v++)w.push_back(x+v);w.push_back(x+Q-q);w.insert(w.end(),dconst.begin(),dconst.end());C.D=w.size();C.block.resize(C.D,vector<Vec>(C.D));Vec tconst(fconst.begin(),fconst.begin()+Q-q);
   for(int s=0;s<C.D;s++)for(int t=s;t<C.D;t++){Vec z=tconst;for(int a=0;a<C.D;a++)if(a<s||a>t)z.push_back(w[a]);C.block[s][t]=prod(z);}
   if(q<=L[1])omitted.push_back(move(C));else cuts.push_back(move(C));
  }
 }
 // Strict coefficient bound |c_i| < base/2: ordinary base digits have
 // no high bit iff all balanced digits are nonnegative (including zero).
 bool nonneg(const Z&n){if(n<0)return false;if(n==0)return true;Z flag;assert(mpz_sizeinbase(n.get_mpz_t(),2)<=mpz_sizeinbase(mask.get_mpz_t(),2));mpz_and(flag.get_mpz_t(),n.get_mpz_t(),mask.get_mpz_t());return flag==0;}
 long inspect(const Z&n,int&first,long&nz){if(nonneg(n)){first=-1;return 0;}Z w=n,c;long neg=0;first=-1;for(int k=0;w!=0;k++){mpz_fdiv_r_2exp(c.get_mpz_t(),w.get_mpz_t(),bits);mpz_fdiv_q_2exp(w.get_mpz_t(),w.get_mpz_t(),bits);if(mpz_tstbit(c.get_mpz_t(),bits-1)){c-=base;w+=1;if(first<0)first=k;neg++;}if(c!=0)nz++;}assert(neg>0);return neg;}
 // The omitted cuts q<=L[1] have nonnegative independent-high numerator
 // by the one-low grid complement. Reconstruct them only for a tuple
 // on which the later-cut polynomial alone has a negative coefficient.
 Z omitted_value(const vector<int>&e,const Z&ff){Z total=0;
  for(const Cut&C:omitted){Z fp=1,ph=0;Vec bl(C.lowB.size(),1),dd(C.D);dd[0]=1;
   for(int j=0;j<h;j++){int v=e[j];const Z&fv=F[v];ph=ph*fv+fp*at(C.highPpart,v);fp*=fv;
    for(int k=0;k<(int)bl.size();k++)bl[k]*=at(C.lowBpart[k],v);
    Vec next(C.D);for(int s=0;s<C.D;s++)if(dd[s]!=0){int t0=j==h-1?C.D-1:s;for(int t=t0;t<C.D;t++){const auto&z=C.block[s][t];if(v<(int)z.size())mpz_addmul(next[t].get_mpz_t(),dd[s].get_mpz_t(),z[v].get_mpz_t());}}dd.swap(next);
   }
   assert(fp==ff);total+=C.lowP*ff+C.highP*ph-C.highB*dd[C.D-1];for(int k=0;k<(int)bl.size();k++)total-=C.lowB[k]*bl[k];
  }return total;
 }
 Result run(){long tuples=0,coeffs=0,neg=0,repairs=0;vector<int>e(h),first;int xneg=-1;
  struct State {Vec dd;Vec bl;};vector<State> init;Z sumLowP=proper,highP=cuts[0].highP;Vec sumHighP=properHigh;for(auto&C:cuts){sumLowP+=C.lowP;for(int k=0;k<(int)C.highPpart.size();k++)sumHighP[k]+=C.highPpart[k];}
  for(auto&C:cuts){State S;S.dd=Vec(C.D);S.dd[0]=1;S.bl=Vec(C.lowB.size(),1);init.push_back(move(S));}
  function<void(int,int,const Z&,const Z&,const vector<State>&)>dfs=[&](int j,int minv,const Z&fp,const Z&ph,const vector<State>&dp){for(int v=minv;v<=maxe;v++){e[j]=v;const Z&fv=F[v];Z ff=fp*fv,hh=ph*fv+fp*sumHighP[v];if(j==h-1){tuples++;Z N=sumLowP*ff+highP*hh;
    for(int q=0;q<(int)cuts.size();q++){auto&C=cuts[q];auto&S=dp[q];
     for(int k=0;k<(int)C.lowB.size();k++)if(v<(int)C.lowBpart[k].size())N-=C.lowB[k]*S.bl[k]*C.lowBpart[k][v];
     Z u=0;for(int s=0;s<C.D;s++)if(S.dd[s]!=0){const auto&z=C.block[s][C.D-1];if(v<(int)z.size())mpz_addmul(u.get_mpz_t(),S.dd[s].get_mpz_t(),z[v].get_mpz_t());}N-=C.highB*u;
    }if(!nonneg(N)){repairs++;N+=omitted_value(e,ff);}int fn;long n=inspect(N,fn,coeffs);if(n){if(!neg){first=e;xneg=fn;}neg+=n;}
   }else{vector<State> next;for(int q=0;q<(int)cuts.size();q++){auto&C=cuts[q];auto&S=dp[q];State T;T.dd=Vec(C.D);T.bl=Vec(C.lowB.size());for(int k=0;k<(int)T.bl.size();k++)if(v<(int)C.lowBpart[k].size())T.bl[k]=S.bl[k]*C.lowBpart[k][v];
    for(int s=0;s<C.D;s++)if(S.dd[s]!=0)for(int t=s;t<C.D;t++){auto&z=C.block[s][t];if(v<(int)z.size())mpz_addmul(T.dd[t].get_mpz_t(),S.dd[s].get_mpz_t(),z[v].get_mpz_t());}next.push_back(move(T));}dfs(j+1,v,ff,hh,next);}
  }};
  dfs(0,0,Z(1),Z(0),init);return{tuples,coeffs,neg,repairs,first,xneg,bits};}
};
int main(int argc,char**argv){assert(argc>=5);int r=atoi(argv[1]),Q=atoi(argv[2]);vector<int>L;for(int i=3;i<argc;i++)L.push_back(atoi(argv[i]));assert(is_sorted(L.begin(),L.end())&&adjacent_find(L.begin(),L.end())==L.end()&&L.front()>=0&&L.back()<Q);auto t=chrono::steady_clock::now();Cert C(r,Q,L);auto R=C.run();cout<<"r="<<r<<" Q="<<Q<<" low=";for(int m:L)cout<<m<<",";cout<<" tuples="<<R.tuples<<" neg="<<R.neg<<" repairs="<<R.repairs<<" bits="<<R.bits<<" secs="<<chrono::duration<double>(chrono::steady_clock::now()-t).count();if(R.neg){cout<<" first=";for(int e:R.first)cout<<e<<",";cout<<" x="<<R.xneg;}cout<<endl;return R.neg?1:0;}
