// Exact rational LLL, delta=3/4. Input: dimension then square integer row basis.
#include <gmpxx.h>
#include <vector>
#include <iostream>
#include <cassert>
using Z=mpz_class;using Q=mpq_class;using namespace std;
int main(){ios::sync_with_stdio(false);cin.tie(nullptr);int n;if(!(cin>>n))return 1;assert(n>0);
 vector<vector<Z>> y(n,vector<Z>(n));for(auto& r:y)for(auto& x:r)cin>>x;
 vector<vector<Q>> star(n,vector<Q>(n)),mu(n,vector<Q>(n));vector<Q> norm(n);
 for(int i=0;i<n;++i){for(int h=0;h<n;++h)star[i][h]=Q(y[i][h]);for(int j=0;j<i;++j){Q d=0;for(int h=0;h<n;++h)d+=Q(y[i][h])*star[j][h];mu[i][j]=d/norm[j];for(int h=0;h<n;++h)star[i][h]-=mu[i][j]*star[j][h];}for(auto& a:star[i])norm[i]+=a*a;assert(norm[i]>0);}
 Q half(1,2),delta(3,4);auto reduce=[&](int i,int j){Q r=mu[i][j]+half;Z z;mpz_fdiv_q(z.get_mpz_t(),r.get_num_mpz_t(),r.get_den_mpz_t());if(z==0)return;for(int h=0;h<n;++h)y[i][h]-=z*y[j][h];for(int h=0;h<j;++h)mu[i][h]-=Q(z)*mu[j][h];mu[i][j]-=Q(z);};
 int k=1;long long steps=0;while(k<n){++steps;reduce(k,k-1);if(norm[k]>=(delta-mu[k][k-1]*mu[k][k-1])*norm[k-1]){for(int j=k-2;j>=0;--j)reduce(k,j);++k;continue;}
 Q q=mu[k][k-1],old=norm[k-1],nw=norm[k]+q*q*old,c=old/nw;mu[k][k-1]=q*c;norm[k]*=c;norm[k-1]=nw;swap(y[k],y[k-1]);for(int j=0;j<k-1;++j)swap(mu[k][j],mu[k-1][j]);for(int i=k+1;i<n;++i){Q t=mu[i][k];mu[i][k]=mu[i][k-1]-q*t;mu[i][k-1]=t+mu[k][k-1]*mu[i][k];}k=max(1,k-1);}
 for(int i=0;i<n;++i){for(int j=0;j<i;++j)assert(abs(mu[i][j])<=half);if(i)assert(norm[i]>=(delta-mu[i][i-1]*mu[i][i-1])*norm[i-1]);}
 cout<<steps<<'\n';for(auto& x:y[0])cout<<x<<' ';cout<<'\n';
}
