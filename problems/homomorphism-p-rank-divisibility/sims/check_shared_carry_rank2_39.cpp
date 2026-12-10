#include <array>
#include <vector>
#include <iostream>
#include <algorithm>
#include <set>
using namespace std;
constexpr int P=3,D=4,N=243,S=16;
using Vec=array<int,D+1>;
int dot(Vec a,Vec b){int x=0;for(int i=0;i<=D;i++)x+=a[i]*b[i];return x%P;}
Vec canon(Vec a){for(int x:a)if(x){if(x==2)for(int &y:a)y=2*y%3;break;}return a;}
int id(Vec a){int r=0;for(int x:a)r=r*3+x;return r;}
int main(){vector<Vec> vec(N);vector<int> support(N);vector<int> projective;for(int n=0;n<N;n++){int q=n;for(int i=D;i>=0;i--){vec[n][i]=q%3;q/=3;}for(int i=0;i<D;i++)if(vec[n][i])support[n]|=1<<i;if(n&&canon(vec[n])==vec[n])projective.push_back(n);}vector<array<unsigned char,N>> zero(N);for(int l=0;l<N;l++)for(int q=0;q<N;q++)zero[l][q]=dot(vec[l],vec[q])==0;
set<array<int,4>> spaces;int best=0;long long cases=0;
for(int l:projective)for(int k:projective){if(k<=l)continue;array<int,4> sp{l,k,0,0};Vec a,b;for(int i=0;i<=D;i++){a[i]=(vec[l][i]+vec[k][i])%3;b[i]=(vec[l][i]+2*vec[k][i])%3;}sp[2]=id(canon(a));sp[3]=id(canon(b));sort(sp.begin(),sp.end());spaces.insert(sp);}
for(auto sp:spaces){array<int,5> ls{0,sp[0],sp[1],sp[2],sp[3]};for(int c=0;c<625;c++){int n=c;array<int,D> l;set<int> used;for(int i=0;i<D;i++){l[i]=ls[n%5];n/=5;if(l[i])used.insert(l[i]);}if(used.size()<2)continue;
array<int,S> A{},B{};for(int q=0;q<N;q++){int an=vec[q][D];if(an==2)continue;bool ok=true;for(int i=0;i<D;i++)if((support[q]>>i&1)&&!zero[l[i]][q]){ok=false;break;}if(!ok)continue;(an?A:B)[support[q]]++;}
int K=0;for(int j=0;j<=S;j++){int z=(j<S?B[j]-A[j]:0)+(j?A[j-1]:0);if(z){K=j;break;}}
cases++;best=max(best,K);if(K>7){cerr<<"FAIL "<<K<<"\n";return 1;}
}}
cout<<"cases="<<cases<<" spaces="<<spaces.size()<<" best="<<best<<" PASS\n";}
