#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <numeric>
#include <vector>
using U=uint64_t;using I=uint64_t;
int root(int n){int r=0;while((r+1)*(r+1)<=n)++r;return r;}int F(int m){return 1+(m+1)*(m+1)/4;}
struct Search{
 int M,d,m,lim;U mask,low[3]={};std::vector<int> pairs,per;I nodes=0,leaves=0,periodic=0,kn=0,nonmin=0,bad=0;
 Search(int M_,int d_,int m_):M(M_),d(d_),m(m_),lim(F(m_)),mask((U(1)<<M)-1){for(int x=0;x<M;++x)low[x%3]|=U(1)<<x;for(int x=1;x<M;++x)if(x<neg(x))pairs.push_back(x);for(int x=1;x<M;++x){int o=order(x);bool p=o>1;for(int i=2;i*i<=o;++i)if(o%i==0)p=false;if(p)per.push_back(x);}}
 int neg(int x){if(d==1)return M-x;return (3-x%3)%3+3*((M/3-x/3)%(M/3));}
 int order(int x){if(d==1)return M/std::gcd(M,x);return std::lcm(3/std::gcd(3,x%3),(M/3)/std::gcd(M/3,x/3));}
 U rotcyc(U x,int a){if(!a)return x;return ((x<<a)|(x>>(M-a)))&mask;}
 U rot(U x,int a){if(d==1)return rotcyc(x,a);int r=a%3,b=a/3;U y=x;if(r==1)y=((x&(low[0]|low[1]))<<1)|((x&low[2])>>2);else if(r==2)y=((x&low[0])<<2)|((x&(low[1]|low[2]))>>1);return rotcyc(y,3*b);}
 bool aper(U x){for(int a:per)if(rot(x,a)==x)return false;return true;}
 void dfs(int i,int n,U B){++nodes;int z=__builtin_popcountll(B),r=m-n;if(n>0&&z+F(r)-1>=lim){++kn;return;}if(!aper(B)){++periodic;return;}if(r==0){++leaves;++bad;printf("BAD M%d d%d m%d size%d\n",M,d,m,z);return;}if(z<F(n)){++nonmin;return;}if(2*(int(pairs.size())-i)<r)return;for(int j=i;j<(int)pairs.size();++j){if(2*(int(pairs.size())-j)<r)break;U C=B|rot(B,pairs[j]);dfs(j+1,n+1,C);if(r>=2)dfs(j+1,n+2,C|rot(C,pairs[j]));}}
 void run(){if(d==1){
 assert(pairs[0]==1);U C=1|rot(1,1);dfs(1,1,C);dfs(1,2,C|rot(C,1));pairs.erase(std::remove_if(pairs.begin(),pairs.end(),[&](int a){return std::gcd(a,M)==1;}),pairs.end());dfs(0,0,1);
 }else dfs(0,0,1);printf("M%d d%d m%d nodes%llu leaves%llu periodic%llu kn%llu nonmin%llu bad%llu\n",M,d,m,(unsigned long long)nodes,(unsigned long long)leaves,(unsigned long long)periodic,(unsigned long long)kn,(unsigned long long)nonmin,(unsigned long long)bad);fflush(stdout);assert(bad==0);}
};
int main(){for(int M:{15,21,33,39,45,51}){int m0=1,mmax=root(4*M-5);while(2*F(m0)<=M+1)++m0;for(int d:{1,3})if(d==1||M==45)for(int m=m0;m<=mmax;++m){Search S(M,d,m);S.run();}}}
