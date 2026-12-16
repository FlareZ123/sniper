// Independent ternary sieve on central radii r=2^L+2^j-1.
// The analytic cutoff used here is 2r < 2^2176, so L <= 2174.
#include <array>
#include <cassert>
#include <iostream>
#include <vector>
using namespace std;
constexpr int W=8,B=6561,Lmax=2174;
struct Block{int hi;array<int,2> count,out;};
int main(){
 vector<Block> tab(B);
 for(int x=0;x<B;x++){
   int t=x;tab[x].hi=-1;for(int i=0;i<W;i++){if(t%3==2)tab[x].hi=i;t/=3;}
   for(int c=0;c<=1;c++){int z=x,carry=c,k=0;for(int i=0;i<W;i++){carry=(2*(z%3)+carry)/3;k+=carry;z/=3;}tab[x].count[c]=k;tab[x].out[c]=carry;}
 }
 vector<vector<int>> p(Lmax+1),q(Lmax+1);p[0]={1};q[0]={0};
 for(int i=1;i<=Lmax;i++){
   int c=0;for(int x:p[i-1]){int z=2*x+c;p[i].push_back(z%B);c=z/B;}if(c)p[i].push_back(c);
   q[i]=p[i];int k=0;while(q[i][k]==0){q[i][k]=B-1;k++;}q[i][k]--;
 }
 long long total=0,badColor=0,badAug=0,good=0;
 for(int L=1;L<=Lmax;L++)for(int j=0;j<=L;j++){
   total++;int c=0,carry=0,v=0,hi=-1,mod=0;
   for(int k=0;k<(int)p[L].size() || c;k++){
     int z=(k<(int)p[L].size()?p[L][k]:0)+(k<(int)q[j].size()?q[j][k]:0)+c;
     c=z/B;z%=B;if(k==0)mod=z%3;
     if(tab[z].hi>=0){hi=k*W+tab[z].hi;if(mod!=2)break;}
     v+=tab[z].count[carry];carry=tab[z].out[carry];
   }
   if(hi>=0&&mod!=2){badColor++;continue;}
   if(hi>=0&&v<hi+1){badAug++;continue;}
   good++;cout<<L<<' '<<j<<'\n';
 }
 cerr<<"total "<<total<<" C3 "<<badColor<<" augmentation "<<badAug<<" remaining "<<good<<'\n';
 assert(total==1LL*(Lmax+1)*(Lmax+2)/2-1);assert(total==badColor+badAug+good);
}
