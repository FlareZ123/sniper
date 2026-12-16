#include <algorithm>
#include <array>
#include <cassert>
#include <cstdlib>
#include <iostream>
#include <map>
#include <numeric>
#include <vector>
using namespace std;
using Key=array<int,6>;
struct Data {int flags=0;};
// Returns exact membership of n in <a,b>, allowing zero coefficients.
bool rep2(int a,int b,int n){if(n<0)return false;int g=gcd(a,b);if(n%g)return false;a/=g;b/=g;n/=g;if(a>b)swap(a,b);for(int i=0;i<a&&i*b<=n;i++)if((n-i*b)%a==0)return true;return false;}
bool rep3(int a,int b,int c,int n){for(int i=0;i*c<=n;i++)if(rep2(a,b,n-i*c))return true;return false;}
bool regular(int C,const array<int,5>&w,const vector<vector<int>>&divs){for(int x:w)for(int e:divs[x]){int l=0,r=0;for(int z:w){l+=z%e==0;r+=(C-z)%e==0;}if(l>r)return false;}return true;}
bool pair_deficient(int C,const array<int,5>&w){for(int i=0;i<5;i++)for(int j=i+1;j<5;j++){int k=0;for(int z:w)k+=rep2(w[i],w[j],C-z);if(k<2)return true;}return false;}
// All coefficients through the reciprocal midpoint, computed in integers.
bool nonnegative(int C,const array<int,5>&w){int t=5*C-2*accumulate(w.begin(),w.end(),0);assert(t>=0);vector<long long> f(t/2+1);f[0]=1;for(int z:w)for(int i=z;i<(int)f.size();i++)f[i]+=f[i-z];for(int z:w){int q=C-z;for(int i=(int)f.size()-1;i>=q;i--)f[i]-=f[i-q];}return *min_element(f.begin(),f.end())>=0;}
// Flags: 1 distinct internal matches, 2 shared internal T + represented other U,
// 4 at least one outsider divides an outside target X,Y,
// 8 shared internal match and both X,Y represented by the outsiders.
int classify(int C,int a,int b,int c,int u,int v){int I[3]={C-a,C-b,C-c};int flag=0;for(int i=0;i<3;i++)for(int j=0;j<3;j++)if(i!=j){if(I[i]%u==0&&I[j]%v==0)flag|=1;if(I[i]%u==0&&I[i]%v==0&&rep2(u,v,I[j]))flag|=2;}int X=C-u,Y=C-v;if(X%u==0||Y%u==0||X%v==0||Y%v==0)flag|=4;for(int z:I)if(z%u==0&&z%v==0&&rep2(u,v,X)&&rep2(u,v,Y))flag|=8;return flag;}

int main(int argc,char**argv){int M=argc>1?atoi(argv[1]):500;if(M<5||M>1000){cerr<<"require 5 <= Cmax <= 1000\n";return 2;}vector<vector<int>> divs(M+1);for(int i=1;i<=M;i++)for(int j=i;j<=M;j+=i)divs[j].push_back(i);map<Key,Data> cases;long long splits=0;for(int C=5;C<=M;C++){for(int X=C/2+1;X<=C-2;X++){int u=C-X;for(int a:divs[X])if(a>1&&2*a<C)for(int b:divs[X])if(b>a&&2*b<C){int g=gcd(a,b);if(g==1||a==b||b%a==0)continue;for(int Y=(C/(2*g)+1)*g;Y<=C-2;Y+=g){if(2*Y<=C||!rep2(a,b,Y))continue;int v=C-Y;for(int c:divs[Y])if(c>1&&2*c<C&&gcd(g,c)==1&&c!=a&&c!=b){if(!rep2(a,c,X)||!rep2(b,c,X)||!rep2(a,c,Y)||!rep2(b,c,Y))continue;if(rep3(a,b,c,C))continue;array<int,5>w{a,b,c,u,v};if(!regular(C,w,divs))continue;array<int,3>t{a,b,c};sort(t.begin(),t.end());Key k{C,t[0],t[1],t[2],min(u,v),max(u,v)};cases[k].flags|=classify(C,a,b,c,u,v);splits++;}}}}}long long nopair=0,covered=0,covered_np=0,neg=0;array<long long,16> all{},np{};int printed=0;for(auto&[k,d]:cases){array<int,5>w{k[1],k[2],k[3],k[4],k[5]};bool p=!pair_deficient(k[0],w);all[d.flags]++;if(p){np[d.flags]++;nopair++;}if(d.flags){covered++;if(p)covered_np++;}if(!nonnegative(k[0],w)){neg++;cerr<<"NEG ";for(int x:k)cerr<<x<<' ';cerr<<'\n';}if(!d.flags&&p&&printed++<10){cout<<"uncovered_no_pair ";for(int x:k)cout<<x<<' ';cout<<'\n';}}cout<<"Cmax="<<M<<" split orientations="<<splits<<" primitive labelled-triple records="<<cases.size()<<" no_deficient_pair="<<nopair<<" covered="<<covered<<" covered_no_pair="<<covered_np<<" negatives="<<neg<<'\n';for(int i=0;i<16;i++)if(all[i])cout<<"mask="<<i<<" all="<<all[i]<<" no_pair="<<np[i]<<'\n';}
