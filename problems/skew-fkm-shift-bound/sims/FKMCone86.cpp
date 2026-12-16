// Exact GMP diagnostic: compile with g++ -O3 -std=c++17 FKMCone86.cpp -lgmpxx -lgmp.
// Use -DFKM_QUOTIENT for the separate height-factor quotient test.
#include <gmpxx.h>
#include <bits/stdc++.h>
using namespace std; using Z=mpz_class; using V=vector<Z>;
struct Pre { int n; vector<V> C; V fact; vector<vector<V>> T; Pre(int n):n(n),C(3*n+3),fact(n+1),T(n+1){
  for(int i=0;i<(int)C.size();++i){C[i].resize(i+1);C[i][0]=C[i][i]=1;for(int j=1;j<i;++j)C[i][j]=C[i-1][j-1]+C[i-1][j];}fact[0]=1;for(int i=1;i<=n;++i)fact[i]=fact[i-1]*i;
 }
 const Z& bin(int a,int b){static const Z zero(0);return (a<0||b<0||b>a)?zero:C[a][b];}
 vector<V>& trans(int A){auto &q=T[A]; if(!q.empty())return q; q.resize(n+1,V(n+1));V p(1,Z(1));for(int k=0;k<=n;k++){Z m=fact[n]/fact[k];for(int i=0;i<=k;i++)for(int j=0;j<=n-k;j++){Z t=p[i]*C[n-k][j]*m;if((n-k-j)%2)t=-t;q[k][i+j]+=t;}if(k<n){V b(k+2);for(int i=0;i<=k;i++){b[i]+=p[i]*(A+k);b[i+1]-=p[i]*k;}p.swap(b);}}return q;}
};
Z det(vector<V> a){int r=a.size();if(!r)return 1;Z prev=1;int sgn=1;for(int k=0;k<r-1;k++){int i=k;while(i<r&&a[i][k]==0)i++;if(i==r)return 0;if(i!=k){swap(a[i],a[k]);sgn=-sgn;}Z v=a[k][k];for(i=k+1;i<r;i++){for(int j=k+1;j<r;j++){Z t=a[i][j]*v-a[i][k]*a[k][j];if(prev!=1)mpz_divexact(t.get_mpz_t(),t.get_mpz_t(),prev.get_mpz_t());a[i][j]=move(t);}a[i][k]=0;}prev=move(v);}return a[r-1][r-1]*sgn;}
struct Stats {long long all=0,checked=0,neg0=0,neg1=0;};
string str(vector<int> a){string s;for(int x:a)s+=to_string(x)+",";return s;}
void check(Pre &P,const vector<int>&p,const vector<int>&x,Stats& st){int r=p.size(),n=P.n;vector<int> l(r),m(r);l[r-1]=p[r-1];for(int i=r-2;i>=0;i--){m[i]=l[i+1]-x[i];l[i]=m[i]+p[i];}int w=l[0];st.all++;if(w<r)return;vector<int> pr=p,xr=x;reverse(pr.begin(),pr.end());reverse(xr.begin(),xr.end());if(tie(p,x)>tie(pr,xr))return;
 int h=0;for(int i=0;i<r;i++)for(int j=i;j<r;j++)if(l[j]>m[i])h=max(h,l[j]-m[i]+j-i);
 int A=max(w,h-1),B=max(w-1,h-1);if(B<1)return;
 vector<vector<int>> ell(r,vector<int>(r)),d=ell;for(int i=0;i<r;i++)for(int j=0;j<r;j++){d[i][j]=l[i]-m[j];ell[i][j]=d[i][j]-i+j;}
 V v(n+1);for(int t=1;t<=n;t++){if(t==1){v[t]=1;continue;}vector<V> a(r,V(r));for(int i=0;i<r;i++)for(int j=0;j<r;j++)a[i][j]=P.bin(t+d[i][j]-1,ell[i][j]);v[t]=det(move(a));if(v[t]<0){cerr<<"det error";exit(3);}}
 V diff(n+1);for(int k=0;k<=n;k++){diff[k]=v[0];if(diff[k]<0){cerr<<"diff error";exit(4);}for(int i=0;i<n-k;i++)v[i]=v[i+1]-v[i];}
#ifndef FKM_QUOTIENT
 auto bad=[&](int a){auto &T=P.trans(a);V c(n+1);for(int k=1;k<=n;k++)if(diff[k]!=0)for(int j=0;j<=n;j++)mpz_addmul(c[j].get_mpz_t(),T[k][j].get_mpz_t(),diff[k].get_mpz_t());for(int j=0;j<=n;j++)if(c[j]<0)return pair<int,Z>(j,c[j]);return pair<int,Z>(-1,0);};
 st.checked++;auto b=bad(B);if(b.first>=0){st.neg0++;auto a=bad(A);if(a.first>=0)st.neg1++;cout<<"NEG n="<<n<<" p="<<str(p)<<" x="<<str(x)<<" w="<<w<<" h="<<h<<" B="<<B<<" j="<<b.first<<" c="<<b.second<<" A="<<A<<" j="<<a.first<<" c="<<a.second<<endl;}
#else
 V F(n+1);V word(1,Z(1));for(int k=0;k<=n;k++){Z m=diff[k]*(P.fact[n]/P.fact[k]);for(int i=0;i<=k;i++)mpz_addmul(F[i].get_mpz_t(),m.get_mpz_t(),word[i].get_mpz_t());if(k<n){V ww(k+2);for(int i=0;i<=k;i++){ww[i]-=k*word[i];ww[i+1]+=word[i];}word.swap(ww);}}
 for(int j=0;j<h;j++){int d=F.size()-1;V Q(d);Q[d-1]=F[d];for(int i=d-1;i>=1;i--)Q[i-1]=F[i]-j*Q[i];if(F[0]!=j*Q[0]){cerr<<"division error";exit(5);}F.swap(Q);}
 st.checked++;for(int j=0;j<(int)F.size();j++)if(F[j]<0){st.neg0++;if(st.neg0<=10)cout<<"NEG_QUOTIENT n="<<n<<" p="<<str(p)<<" x="<<str(x)<<" w="<<w<<" h="<<h<<" j="<<j<<" c="<<F[j]<<endl;break;}
#endif
}
void exhaustive(Pre &P,int rem,vector<int>&p,vector<int>&x,Stats&st){if(!rem){check(P,p,x,st);return;}for(int k=1;k<=rem;k++){int bound=p.empty()?1:min(k,p.back());for(int a=1;a<=bound;a++){if(!p.empty())x.push_back(a);p.push_back(k);exhaustive(P,rem-k,p,x,st);p.pop_back();if(!p.empty())x.pop_back();}}}
int main(int argc,char**argv){if(argc<3)return 1;string mode=argv[1];int n=atoi(argv[2]);if(mode=="exh"){Pre P(n);Stats st;vector<int>p,x;exhaustive(P,n,p,x,st);cout<<"DONE "<<n<<" all="<<st.all<<" checked="<<st.checked<<" neg0="<<st.neg0<<" neg1="<<st.neg1<<endl;}else{if(argc<4)return 1;int trials=atoi(argv[3]),seed=argc>4?atoi(argv[4]):86;mt19937 rng(seed);map<int,unique_ptr<Pre>> ps;Stats st;for(int it=0;it<trials;it++){int r=4+rng()%min(14,max(1,n/4-3));vector<int>p(r),x(r-1);int b=2+rng()%max(2,n/r-1);for(int i=0;i<r;i++){int q=rng()%8; p[i]=q==0?1:q==1?1+rng()%(2*b):max(1,b+(int)(rng()%5)-2);}int N=accumulate(p.begin(),p.end(),0);if(N>n||N<16)continue;for(int i=0;i<r-1;i++){int m=min(p[i],p[i+1]);switch(rng()%5){case 0:x[i]=1;break;case 1:x[i]=1+rng()%m;break;case 2:x[i]=m;break;case 3:x[i]=max(1,m-(int)(rng()%3));break;default:x[i]=(m+1)/2;}}
 if(!ps.count(N)){if(ps.size()>8)ps.clear();ps[N]=make_unique<Pre>(N);}check(*ps[N],p,x,st);if((it+1)%1000==0)cerr<<"RANDOM "<<it+1<<" checked="<<st.checked<<" neg0="<<st.neg0<<" neg1="<<st.neg1<<endl;}
 cout<<"DONE random nmax="<<n<<" trials="<<trials<<" generated="<<st.all<<" checked="<<st.checked<<" neg0="<<st.neg0<<" neg1="<<st.neg1<<endl;}}
