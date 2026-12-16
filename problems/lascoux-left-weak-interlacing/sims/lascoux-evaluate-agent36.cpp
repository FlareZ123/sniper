#include <gmpxx.h>
#include <bits/stdc++.h>
#include <omp.h>
using namespace std;
using Z=mpz_class;
using Perm=vector<int>;
int N,D,B,vL,maxbits,L;
Z prime;
vector<Z> powers;
vector<Perm> perms;
map<Perm,int> ids;
vector<vector<int>> nexts,children;
vector<int> depths,parentedge;
vector<vector<Z>> mons,M,H;
vector<Z> invL,lambda;
atomic<int> seen=0;
vector<Z> binomrow(int n){vector<Z> a(n+1);a[0]=1;for(int j=1;j<=n;j++)a[j]=a[j-1]*(n-j+1)/j;return a;}
void init(int n){
 N=n;D=n*(n-1)/2;
 Perm p(n);iota(p.begin(),p.end(),0);
 do{int id=perms.size();ids[p]=id;perms.push_back(p);}while(next_permutation(p.begin(),p.end()));
 int F=perms.size();nexts.assign(F,vector<int>(N-1));children.resize(F);depths.resize(F);parentedge.resize(F);H.resize(F);
 for(int id=0;id<F;id++){
   p=perms[id];int d=0;for(int i=0;i<N;i++)for(int j=i+1;j<N;j++)d+=p[i]>p[j];depths[id]=d;
   int last=-1;
   for(int i=0;i<N-1;i++){if(p[i]>p[i+1])last=i;swap(p[i],p[i+1]);nexts[id][i]=ids[p];swap(p[i],p[i+1]);}
   if(last>=0){children[nexts[id][last]].push_back(id);parentedge[id]=last;}
 }
 // Base 2^B exceeds Weyl dimension for k<=D.
 Z bound=1,den=1;for(int i=0;i<N;i++)for(int j=i+1;j<N;j++){bound*=D*(lambda[i]-lambda[j])+j-i;den*=j-i;}
 assert(bound%den==0);bound/=den; B=mpz_sizeinbase(bound.get_mpz_t(),2);prime=Z(1)<<B;
 cerr<<"N="<<N<<" D="<<D<<" F="<<F<<" base bits="<<mpz_sizeinbase(prime.get_mpz_t(),2)<<"\n";
 L=1;for(int i=1;i<N;i++)L=lcm(L,i);
 vL=__builtin_ctz(L);maxbits=B*(D+1)+vL*D;
 powers.resize(D+2);powers[D+1]=Z(1)<<maxbits;
 Z il;Z l=L>>vL;mpz_invert(il.get_mpz_t(),l.get_mpz_t(),prime.get_mpz_t());invL.resize(D+1);invL[0]=1;for(int i=1;i<=D;i++){Z u=invL[i-1]*il;mpz_fdiv_r_2exp(invL[i].get_mpz_t(),u.get_mpz_t(),B);}
 M.assign(N,vector<Z>(N));for(int a=0;a<N;a++)for(int b=0;b<N;b++)if(a!=b)M[a][b]=(1+prime*a)*(L/(a-b));
 vector<vector<Z>> single(N,vector<Z>(N));
 for(int i=0;i<N;i++)for(int j=0;j<N;j++){Z base=1+prime*j;mpz_powm(single[i][j].get_mpz_t(),base.get_mpz_t(),lambda[i].get_mpz_t(),powers[D+1].get_mpz_t());}
 mons.assign(F,vector<Z>(D+1));
 for(int id=0;id<F;id++){
  Z m=1;for(int i=0;i<N;i++)m=(m*single[i][perms[id][i]])%powers[D+1];
  mons[id][0]=1;for(int k=1;k<=D;k++)mons[id][k]=(mons[id][k-1]*m)%powers[D+1];
 }
}
using Weights=vector<pair<int,Z>>;
Weights step(const Weights& w,int i){
 map<int,Z> a;for(auto& [id,v]:w){auto& p=perms[id];a[id]+=v*M[p[i]][p[i+1]];a[nexts[id][i]]+=v*M[p[i+1]][p[i]];}
 Weights out;out.reserve(a.size());for(auto& [id,v]:a)if(v!=0)out.emplace_back(id,move(v));return out;
}
vector<Z> compute(const Weights& w,int d){
 vector<Z> P(d+1);Z sum,rem;
 for(int k=0;k<=d;k++){
  sum=0;for(auto& [id,v]:w)mpz_addmul(sum.get_mpz_t(),v.get_mpz_t(),mons[id][k].get_mpz_t());
  int shift=(B+vL)*d;mpz_fdiv_r_2exp(rem.get_mpz_t(),sum.get_mpz_t(),shift+B);
  assert(mpz_divisible_2exp_p(rem.get_mpz_t(),shift));
  mpz_tdiv_q_2exp(rem.get_mpz_t(),rem.get_mpz_t(),shift);
  Z u=rem*invL[d];mpz_fdiv_r_2exp(P[k].get_mpz_t(),u.get_mpz_t(),B);
 }
 assert(P[0]==1);
 auto b=binomrow(d+1);vector<Z> h(d+1);
 for(int j=0;j<=d;j++)for(int i=0;i<=j;i++){if(i%2)h[j]-=b[i]*P[j-i];else h[j]+=b[i]*P[j-i];}
 while(h.size()>1&&h.back()==0)h.pop_back();
 return h;
}
void print(int id,const vector<Z>& h){for(int i:perms[id])cout<<i+1;cout<<" "<<depths[id]<<" ";for(auto &z:h)cout<<z<<" ";cout<<"\n";}
void dfs(int id,const Weights& w){
 H[id]=compute(w,depths[id]);
 #pragma omp critical
 {print(id,H[id]);int ss=++seen;if(ss%500==0)cerr<<"seen "<<ss<<" current depth "<<depths[id]<<"\n";}
 for(int child:children[id]){auto ww=step(w,parentedge[child]);dfs(child,ww);}
}
vector<pair<int,Weights>> frontier;
void split(int id,const Weights& w,int cutoff){
 if(depths[id]>=cutoff){frontier.push_back({id,w});return;}
 H[id]=compute(w,depths[id]);print(id,H[id]);seen++;
 for(int child:children[id]){auto ww=step(w,parentedge[child]);split(child,ww,cutoff);}
}
int main(int argc,char**argv){assert(argc>=2);int n=atoi(argv[1]);assert(n>=2&&n<=9&&(argc==2||argc==n+2));for(int i=0;i<n;i++)lambda.push_back(argc>2?Z(argv[i+2]):Z(n-1-i));for(int i=0;i<n;i++){assert(lambda[i]>=0);if(i)assert(lambda[i-1]>=lambda[i]);}init(n);split(0,{{0,Z(1)}},3);
 #pragma omp parallel for schedule(dynamic)
 for(int j=0;j<(int)frontier.size();j++)dfs(frontier[j].first,frontier[j].second);
 cerr<<"DONE "<<seen<<"\n";}
