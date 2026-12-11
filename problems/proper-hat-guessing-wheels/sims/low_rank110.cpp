#include <array>
#include <vector>
#include <algorithm>
#include <set>
#include <iostream>
#include <map>
using namespace std;
using A=array<int,8>;
const array<A,2> US={A{7,56,70,100,112,131,137,152},A{7,50,76,100,112,131,137,152}};
int pop(int x){return __builtin_popcount((unsigned)x);}
int rank8(A L){const int p=10007;int M[8][8];for(int i=0;i<8;i++)for(int j=0;j<8;j++)M[i][j]=(L[i]>>j&1)?1:p-1;int r=0;for(int j=0;j<8;j++){int i=r;while(i<8&&!M[i][j])i++;if(i==8)continue;for(int k=0;k<8;k++)swap(M[i][k],M[r][k]);for(int i=r+1;i<8;i++)if(M[i][j]){int x=M[i][j],y=M[r][j];for(int k=j;k<8;k++)M[i][k]=((y*M[i][k]-x*M[r][k])%p+p)%p;}r++;}return r;}
A trans(A U){A a{};for(int i=0;i<8;i++)for(int j=0;j<8;j++)if(U[i]>>j&1)a[j]|=1<<i;return a;}
A partner(A U){vector<int> b;for(int i=0;i<8;i++)for(int j=i+1;j<8;j++)for(int k=j+1;k<8;k++)if((U[i]|U[j]|U[k])==255)b.push_back((1<<i)|(1<<j)|(1<<k));if(b.size()!=8)abort();A a{};copy(b.begin(),b.end(),a.begin());sort(a.begin(),a.end());return a;}
A relabel(A M,A p){A a{};for(int i=0;i<8;i++)for(int j=0;j<8;j++)if(M[i]>>j&1)a[p[i]]|=1<<p[j];return a;}
int main(){map<A,int> counts;for(int t=0;t<2;t++){A b=partner(US[t]);do{bool ok=true;A L{};for(int i=0;i<8;i++){if(b[i]>>i&1){ok=false;break;}L[i]=255^b[i]^(1<<i);}if(!ok)continue;int rank=rank8(L);if(rank>3)continue;A p{0,1,2,3,4,5,6,7},best;best.fill(256);do{best=min(best,relabel(L,p));}while(next_permutation(p.begin(),p.end()));counts[best]++;}while(next_permutation(b.begin(),b.end()));}cout<<"low rank canonical "<<counts.size()<<'\n';for(auto [L,n]:counts){cout<<rank8(L)<<" "<<n<<" |";for(int x:L)cout<<" "<<x;auto T=trans(L);cout<<" |";for(int x:T)cout<<" "<<x;cout<<" | ";set<int> R,C;for(int x:L)R.insert(min(x,255^x));for(int x:T)C.insert(min(x,255^x));cout<<R.size()<<" "<<C.size()<<'\n';}}
