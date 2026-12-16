// Exact upper P_(N+1) conditional on one extra mark capped by a bin boundary.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <vector>
using namespace std;using I=__int128_t;using U=uint64_t;
constexpr uint32_t D=1000000000U;constexpr I LIM=(I(1)<<126)-1;
U C[64][32];int nb=16,N=9,bn=13,bd=20,split=12,Q;vector<vector<I>>pw;vector<I>fac;
I mul(I a,I b){assert(a>=0&&b>=0&&(!b||a<=LIM/b));return a*b;}
uint32_t upper(I a,I b){assert(a>=0&&a<=b&&b>0&&b<=LIM/10);U z=0;I whole=a/b;a%=b;for(int k=0;k<9;k++){a*=10;z=z*10+U(a/b);a%=b;}z+=U(whole)*D;if(a)z++;assert(z<=D);return z;}
vector<int> unrank(U r){vector<int>x(N);int y=nb+N-2;for(int i=N;i>=1;i--){while(C[y][i]>r)y--;r-=C[y][i];x[i-1]=y-i+1;y--;}assert(!r);return x;}
uint32_t tail(const vector<int>&x,int extra){vector<int>v;int sum=0;I prod=1;for(int i:x){int z=bn*(i+1);v.push_back(z);sum+=z;prod=mul(prod,z);}v.push_back(extra);sum+=extra;prod=mul(prod,extra);int n=v.size();if(sum<=Q)return 0;vector<int>co(Q+1);co[0]=1;int end=0;for(int z:v){for(int k=min(Q,end+z);k>=z;k--)co[k]-=co[k-z];end=min(Q,end+z);}I f=0;for(int k=0;k<=end;k++)f+=I(co[k])*pw[n][Q-k];I den=mul(fac[n],prod);assert(f>=0&&f<=den);return upper(den-f,den);}
int main(int argc,char**argv){if(argc==6){nb=stoi(argv[1]);N=stoi(argv[2]);bn=stoi(argv[3]);bd=stoi(argv[4]);split=stoi(argv[5]);}assert(nb>=2&&N>=3&&N<=9&&N%2&&split>=1&&split<nb);Q=bd*nb;
 for(int i=0;i<64;i++){C[i][0]=1;for(int j=1;j<=min(i,31);j++)C[i][j]=(i?C[i-1][j]+C[i-1][j-1]:0);}pw.assign(N+2,vector<I>(Q+1,1));fac.assign(N+2,1);for(int n=1;n<=N+1;n++){fac[n]=mul(fac[n-1],n);for(int j=0;j<=Q;j++)pw[n][j]=mul(pw[n-1][j],j);}assert(pw[N+1][Q]<=LIM/(I(1)<<(N+1)));
 U count=C[nb+N-1][N];vector<uint32_t>a(count),b(count);vector<uint8_t>groups(count);
 #pragma omp parallel for schedule(static)
 for(U r=0;r<count;r++){auto x=unrank(r);groups[r]=count_if(x.begin(),x.end(),[](int j){return j>=split;});a[r]=tail(x,bn*split);b[r]=tail(x,bn*nb);assert(a[r]<=b[r]);}
 string name="tail-"+to_string(nb)+"-"+to_string(N)+"-"+to_string(bn)+"-"+to_string(bd)+"-"+to_string(split)+".bin";ofstream out(name,ios::binary);out.write((char*)&count,8);out.write((char*)groups.data(),count);out.write((char*)a.data(),count*4);out.write((char*)b.data(),count*4);assert(out);cerr<<"wrote "<<name<<" count "<<count<<"\n";
}
