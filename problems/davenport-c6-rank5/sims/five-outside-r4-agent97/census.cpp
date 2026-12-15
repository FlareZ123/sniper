#include <bits/stdc++.h>
using namespace std;
using R=array<int,5>;using K=array<int,4>;
int p3[5]={1,3,9,27,81};
int add(int a,int b,int d=4){int s=0;for(int i=0;i<d;i++)s+=p3[i]*((a/p3[i]+b/p3[i])%3);return s;}
int neg(int a,int d=4){return add(a,a,d);}
int enc(R a){int r=0;for(int i=1;i<5;i++)r+=p3[i-1]*a[i];return r;}
R dec(int x){R r{};for(int i=1;i<5;i++)r[i]=x/p3[i-1]%3;return r;}
int main(){for(int pat:{0,3}){R beta=pat?R{1,1,1,2,2}:R{2,2,2,2,2};vector<int> masks;for(int m=1;m<32;m++){int b=0;for(int j=0;j<5;j++)if(m>>j&1)b+=beta[j];if(b%3==0)masks.push_back(m);}assert(masks.size()==10);int cov[81]={};for(int c=0;c<81;c++){R r=dec(c);for(int i=0;i<10;i++){int s=0;for(int j=0;j<5;j++)if(masks[i]>>j&1)s+=r[j];if(s%3==1)cov[c]|=1<<i;}}vector<array<int,81>> act;R perm{0,1,2,3,4};do{bool ok=true;for(int i=0;i<5;i++)if(beta[i]!=beta[perm[i]])ok=false;if(!ok)continue;array<int,81> map{};for(int c=0;c<81;c++){R a=dec(c),b{};int shift=(a[perm[0]]*beta[0])%3;for(int i=0;i<5;i++)b[i]=(a[perm[i]]+6-shift*beta[i])%3;map[c]=enc(b);}act.push_back(map);}while(next_permutation(perm.begin(),perm.end()));map<array<int,5>,long long> hist;long long raw=0,orbits=0;for(int a=0;a<81;a++)for(int b=a;b<81;b++)for(int c=b;c<81;c++)for(int d=c;d<81;d++){K k{a,b,c,d};if((cov[a]|cov[b]|cov[c]|cov[d])!=1023)continue;raw++;bool canon=true;for(auto&f:act){K l{f[a],f[b],f[c],f[d]};sort(l.begin(),l.end());if(l<k){canon=false;break;}}if(!canon)continue;R e{};for(int i=0;i<4;i++){R r=dec(k[i]);for(int j=0;j<5;j++)e[j]+=p3[i]*r[j];}
 int q[3][81]={}; bool supp[3][81]={};for(int m=0;m<32;m++){int b=0,h=0;for(int j=0;j<5;j++)if(m>>j&1){b+=beta[j];h=add(h,e[j]);}for(int x=0;x<16;x++){int z=h;for(int i=0;i<4;i++)if(x>>i&1)z=add(z,p3[i]);supp[b%3][z]=1;q[b%3][z]+=((__builtin_popcount(m)+__builtin_popcount(x))&1)?-1:1;}}
 bool qok=true;for(int b=0;b<3;b++)for(int x=0;x<81;x++)if((q[b][x]-(1+b))%3!=0)qok=false;if(!qok)continue;orbits++;int priv=0,unique=0;for(int i=0;i<4;i++){int o=0;for(int j=0;j<4;j++)if(i!=j)o|=cov[k[j]];int n=__builtin_popcount(cov[k[i]]&~o);priv+=(n>0);unique+=n;}
 vector<int> holes;for(int x=0;x<81;x++)if(!supp[2][neg(x)])holes.push_back(x);
 int span[81]={};span[0]=1;for(int x:holes){int a=add(x,neg(holes[0]));int old[81];copy(span,span+81,old);for(int y=0;y<81;y++)if(old[y]){span[add(y,a)]=1;span[add(y,neg(a))]=1;}}int r=0,n=accumulate(span,span+81,0);while(n>1){r++;n/=3;}
 int maxhole=0;for(int i=0;i<4;i++){int counts[3]={};for(int h:holes)counts[h/p3[i]%3]++;maxhole=max(maxhole,*max_element(counts,counts+3));}
 hist[{priv,unique,(int)holes.size(),r,maxhole}]++;
 cout<<pat;for(int x:k)cout<<' '<<x;cout<<" E";for(int x:e)cout<<' '<<x;cout<<" priv "<<priv<<" uniq "<<unique<<" holes "<<holes.size()<<" affine "<<r<<" holemax "<<maxhole<<'\n';
 }cerr<<"pat "<<pat<<" raw "<<raw<<" orbits "<<orbits<<'\n';for(auto [k,v]:hist){for(auto x:k)cerr<<x<<' ';cerr<<": "<<v<<'\n';}}
}
