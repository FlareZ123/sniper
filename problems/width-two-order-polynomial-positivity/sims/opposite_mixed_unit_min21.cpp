#include <boost/multiprecision/cpp_int.hpp>
#include <cstdint>
#include <iostream>
#include <vector>
using boost::multiprecision::uint512_t;
using namespace std;
int main(int argc,char**argv){
 int maxn=argc>1?stoi(argv[1]):414; if(maxn<7||maxn>450)return 2;
 vector<vector<uint512_t>> C(maxn+1);
 for(int n=0;n<=maxn;n++){C[n].resize(n+1);C[n][0]=C[n][n]=1;for(int k=1;k<n;k++)C[n][k]=C[n-1][k-1]+C[n-1][k];}
 vector<uint64_t> checked(maxn+1),negative(maxn+1);
 for(int v=2;v<=maxn-5;v++)for(int s=1;s<=maxn-v-4;s++)for(int w=1;w<=maxn-v-s-3;w++){
  int L=s+w;int64_t c=int64_t(v+1)*(w+v)-int64_t(s)*(v-1);
  if(c>=0)continue;
  for(int b=1;b<=maxn-v-s-w-2;b++){
   int64_t D=c*(L+1)+int64_t(s)*v*(v-1)*b;
   if(D>=0)break;
   int n=v+s+w+b+2;checked[n]++;
   int64_t E=int64_t(s)*(b+2)*(w+v)*(L+1);
   if(C[L+b][b]*uint64_t(-D)>C[s+b][b]*uint64_t(E)){
    negative[n]++;cout<<"negative "<<n<<" "<<v<<" "<<w<<" "<<s<<" "<<b<<"\n";
   }
  }
 }
 uint64_t total=0,neg=0;
 for(int n=0;n<=maxn;n++){total+=checked[n];neg+=negative[n];if(negative[n])cout<<"order "<<n<<" checked "<<checked[n]<<" negative "<<negative[n]<<"\n";}
 cout<<"total nontrivial exact comparisons "<<total<<" negative "<<neg<<"\n";
}
