// Exact symbolic early-cut certificate, compact signed fixed-width arithmetic.
// g++ -O3 -std=c++17 -DLIMBS=3 affine_rank_certificate.cpp -lgmpxx -lgmp -o cert
#include <gmpxx.h>
#include <array>
#include <vector>
#include <algorithm>
#include <iostream>
#include <chrono>
#include <cassert>
#include <cstdlib>
#include <cstdint>
#include <limits>
using namespace std;
#ifndef LIMBS
#define LIMBS 3
#endif
constexpr int BITS=7;
struct Int {
 uint64_t a[LIMBS]={};
 Int()=default;
 Int(int64_t x){a[0]=uint64_t(x);for(int i=1;i<LIMBS;i++)a[i]=x<0?UINT64_MAX:0;}
 bool zero()const {uint64_t u=0;for(int i=0;i<LIMBS;i++)u|=a[i];return !u;}
 bool neg()const{return a[LIMBS-1]>>63;}
 Int& operator+=(const Int&b){unsigned __int128 carry=0;for(int i=0;i<LIMBS;i++){carry=(unsigned __int128)a[i]+b.a[i]+(carry>>64);a[i]=(uint64_t)carry;}return *this;}
 Int opposite()const{Int r;for(int i=0;i<LIMBS;i++)r.a[i]=~a[i];r+=Int(1);return r;}
 Int scale(int64_t s)const{if(s==1)return *this;if(s==-1)return opposite();if(s==0)return Int(0);Int r;uint64_t t=s<0?uint64_t(-s):uint64_t(s);unsigned __int128 carry=0;for(int i=0;i<LIMBS;i++){carry=(unsigned __int128)a[i]*t+(carry>>64);r.a[i]=(uint64_t)carry;}if(s<0)r=r.opposite();return r;}
};
struct Term{uint64_t k;Int c;};using Poly=vector<Term>;using Form=vector<int>;using Forms=vector<Form>;
struct Shift{uint64_t k;int c;};
vector<Shift> shifts(const Form&f){vector<Shift>s;for(int j=0;j<(int)f.size();j++)if(f[j])s.push_back({j==0?0:1ULL<<((j-1)*BITS),f[j]});return s;}
Poly add(Poly a,Poly b,int64_t scale=1){if(b.empty()||!scale)return a;if(a.empty()){for(auto&t:b)t.c=t.c.scale(scale);return b;}Poly out;out.reserve(a.size()+b.size());size_t i=0,j=0;while(i<a.size()&&j<b.size()){if(a[i].k<b[j].k)out.push_back(a[i++]);else if(b[j].k<a[i].k){out.push_back({b[j].k,b[j].c.scale(scale)});j++;}else{Int v=a[i].c;v+=b[j].c.scale(scale);if(!v.zero())out.push_back({a[i].k,v});i++;j++;}}while(i<a.size())out.push_back(a[i++]);while(j<b.size()){out.push_back({b[j].k,b[j].c.scale(scale)});j++;}return out;}
Poly mul_lin(Poly p,const Form&f){if(p.empty())return p;auto S=shifts(f);if(S.empty())return {};if(S.size()==1){for(auto&t:p){t.k+=S[0].k;t.c=t.c.scale(S[0].c);}return p;}
 Poly out;out.reserve(min(p.size()*S.size(),p.size()+p.size()/3+1000));size_t idx[10]={};assert(S.size()<=10);uint64_t keys[10];for(size_t a=0;a<S.size();a++)keys[a]=p[0].k+S[a].k;
 for(;;){uint64_t k=UINT64_MAX;for(size_t a=0;a<S.size();a++)k=min(k,keys[a]);if(k==UINT64_MAX)break;Int c;for(size_t a=0;a<S.size();a++)if(keys[a]==k){c+=p[idx[a]].c.scale(S[a].c);idx[a]++;keys[a]=idx[a]<p.size()?p[idx[a]].k+S[a].k:UINT64_MAX;}if(!c.zero())out.push_back({k,c});}return out;
}
Poly prod(Forms F,Poly p={{0,Int(1)}}){stable_sort(F.begin(),F.end(),[](const Form&a,const Form&b){return count_if(a.begin(),a.end(),[](int c){return c!=0;})<count_if(b.begin(),b.end(),[](int c){return c!=0;});});for(const auto&f:F)p=mul_lin(move(p),f);return p;}
Form comb(const Form&a,const Form&b,int s=1){Form out=a;for(int i=0;i<(int)a.size();i++)out[i]+=s*b[i];return out;}
int norm(const Form&f){int n=0;for(int u:f)n+=abs(u);return n;}
mpz_class boundprod(const Forms&F){mpz_class b=1;for(auto&f:F)b*=norm(f);return b;}
Forms join(Forms a,const Forms&b){a.insert(a.end(),b.begin(),b.end());return a;}
int64_t fact(int n){int64_t a=1;for(int i=2;i<=n;i++){assert(a<=INT64_MAX/i);a*=i;}return a;}
struct Result{size_t count,neg;uint64_t first;int boundbits;};
Result certificate(int r,int Q,const vector<int>&low){int l=low.size(),h=r-l,nv=h+1;assert(nv*BITS<=63);assert(r*Q+r*(r-1)/2< (1<<BITS));auto C=[&](int k){Form f(nv+1);f[0]=k;return f;};Form x=C(0);x[1]=1;vector<Form>M;for(int k:low)M.push_back(C(k));for(int i=0;i<h;i++){Form f=C(Q+i);for(int j=0;j<=i;j++)f[j+2]=1;M.push_back(f);}vector<Forms>F(r);for(int i=0;i<r;i++){if(i<l){for(int v=0;v<low[i];v++)F[i].push_back(comb(x,C(v)));}else for(int v=0;v<Q;v++)F[i].push_back(comb(x,comb(M[i],C(v-Q))));}
 Forms V;for(int i=0;i<r;i++)for(int j=i+1;j<r;j++)V.push_back(comb(M[j],M[i],-1));
 // A priori absolute l1 bound on all summands, hence all intermediate coefficients.
 mpz_class bound=0;for(int j=0;j<r;j++){
  Forms Vj,H;for(int i=0;i<r;i++)if(i!=j){H=join(move(H),F[i]);for(int k=i+1;k<r;k++)if(k!=j)Vj.push_back(comb(M[k],M[i],-1));}
  int n=F[j].size();for(int q=1;q<=n;q++){Forms pp=F[j];pp.erase(pp.begin()+n-q);Forms bb(F[j].begin(),F[j].begin()+n-q),lag;for(int i=0;i<r;i++)if(i!=j)lag.push_back(comb(comb(C(q),M[i],-1),x,-1));bound+=boundprod(join(join(V,H),pp));bound+=fact(q-1)*boundprod(join(join(join(Vj,H),bb),lag));}
 }
 int bbits=mpz_sizeinbase(bound.get_mpz_t(),2);if(bbits>=64*LIMBS){cerr<<"bound too large "<<bbits<<endl;exit(3);}assert(bound < (mpz_class(1)<<(64*LIMBS-1)));
 Poly total;for(int j=0;j<r;j++){int n=F[j].size();if(!n)continue;Forms dist,Vj,H;for(int i=0;i<r;i++)if(i!=j){dist.push_back(comb(M[max(i,j)],M[min(i,j)],-1));H=join(move(H),F[i]);for(int k=i+1;k<r;k++)if(k!=j)Vj.push_back(comb(M[k],M[i],-1));}
  Poly A;for(int q=1;q<=n;q++){Forms pp=F[j];pp.erase(pp.begin()+n-q);Forms bb(F[j].begin(),F[j].begin()+n-q),lag;for(int i=0;i<r;i++)if(i!=j)lag.push_back(comb(comb(C(q),M[i],-1),x,-1));A=add(move(A),prod(join(pp,dist)));A=add(move(A),prod(join(bb,lag)),((r-1-j)%2?1:-1)*fact(q-1));}
  total=add(move(total),prod(join(Vj,H),move(A)));
 }
 size_t neg=0;uint64_t first=0;for(const auto&t:total)if(t.c.neg()){if(!neg)first=t.k;neg++;}return {total.size(),neg,first,bbits};
}
void combinations(int Q,int l,int minv,vector<int>&cur,vector<vector<int>>&out){if(l==0){out.push_back(cur);return;}for(int k=minv;k<=Q-l;k++){cur.push_back(k);combinations(Q,l-1,k+1,cur,out);cur.pop_back();}}
int main(int argc,char**argv){if(argc<3)return 2;int r=atoi(argv[1]),Q=atoi(argv[2]);vector<vector<int>>sets;vector<int>cur;for(int l=2;l<=r;l++)combinations(Q,l,0,cur,sets);
 int start=argc>3?atoi(argv[3]):0,stride=argc>4?atoi(argv[4]):1,stop=argc>5?atoi(argv[5]):sets.size();for(int i=start;i<min(stop,(int)sets.size());i+=stride){auto t=chrono::steady_clock::now();auto v=certificate(r,Q,sets[i]);cout<<i<<" ";for(int k:sets[i])cout<<k<<",";cout<<" count="<<v.count<<" negatives="<<v.neg<<" boundbits="<<v.boundbits<<" secs="<<chrono::duration<double>(chrono::steady_clock::now()-t).count()<<endl;if(v.neg){cerr<<"negative packed exponent="<<v.first<<endl;return 1;}}
 cout<<"DONE "<<start<<" "<<stride<<endl;
}
