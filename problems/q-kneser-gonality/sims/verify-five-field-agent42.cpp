// Independent full verifier, no cyclic symmetry or shortened code bases.
#include <array>
#include <algorithm>
#include <cassert>
#include <functional>
#include <iostream>
#include <fstream>
#include <vector>
using namespace std;
using Mat=vector<vector<int>>;
int p,e,q; vector<int> f;
int A[32][32],M[32][32],N[32],I[32];
vector<int> digits(int x){vector<int> a(e);for(int&v:a){v=x%p;x/=p;}return a;}
int encode(const vector<int>&a){int x=0;for(int j=e-1;j>=0;--j)x=x*p+a[j];return x;}
void field(int Q){q=Q;p=q;e=1;f={0};
 if(q==4){p=2;e=2;f={1,1};}if(q==8){p=2;e=3;f={1,1,0};}if(q==9){p=3;e=2;f={1,0};}if(q==16){p=2;e=4;f={1,1,0,0};}
 for(int x=0;x<q;++x)for(int y=0;y<q;++y){auto a=digits(x),b=digits(y),c=a;for(int j=0;j<e;++j)c[j]=(a[j]+b[j])%p;A[x][y]=encode(c);vector<int> d(2*e-1);for(int i=0;i<e;i++)for(int j=0;j<e;j++)d[i+j]=(d[i+j]+a[i]*b[j])%p;for(int i=2*e-2;i>=e;i--)for(int j=0;j<e;j++)d[i-e+j]=(d[i-e+j]+p*p-d[i]*f[j])%p;d.resize(e);M[x][y]=encode(d);if(!A[x][y])N[x]=y;if(M[x][y]==1)I[x]=y;}
 for(int x=1;x<q;x++)assert(I[x]);
}
int matrank(Mat a,int c){int r=0;for(int j=0;j<c&&r<(int)a.size();j++){int z=r;while(z<(int)a.size()&&!a[z][j])z++;if(z==(int)a.size())continue;swap(a[r],a[z]);int inv=I[a[r][j]];for(int i=r+1;i<(int)a.size();i++)if(a[i][j]){int k=N[M[a[i][j]][inv]];a[i][j]=0;for(int l=j+1;l<c;l++)a[i][l]=A[a[i][l]][M[k][a[r][l]]];}r++;}return r;}
int main(int argc,char**argv){assert(argc==2);ifstream in(argv[1]);int d;in>>q>>d;field(q);Mat g(d,vector<int>(35));string s;for(auto&r:g){in>>s;assert(s.size()==35);for(int j=0;j<35;j++){char a=s[j];r[j]=a<='9'?a-'0':a-'a'+10;assert(r[j]>=0&&r[j]<q);}}assert(matrank(g,35)==d);int projections=0;
 for(int mask=0;mask<128;mask++)if(__builtin_popcount((unsigned)mask)==4){Mat r(d);for(int i=0;i<d;i++)for(int j=0;j<35;j++)if(mask>>(j/5)&1)r[i].push_back(g[i][j]);assert(matrank(r,20)==d);projections++;}
 array<int,7> c{},cnt{},beta{};long long tests=0,partitions=0;int minrank=2*d;
 function<void(int,int)> part=[&](int i,int n){if(i==7){if(n<3||n>q+1)return;partitions++;beta[2]=1;function<void(int,int)> assign=[&](int j,int used){if(j==n){Mat a(35,vector<int>(2*d));for(int l=0;l<35;l++){int z=c[l/5];for(int h=0;h<d;h++){a[l][h]=z==1?0:g[h][l];a[l][d+h]=z==0?0:z==1?g[h][l]:M[beta[z]][g[h][l]];}}int r=matrank(a,2*d);minrank=min(minrank,r);assert(r==2*d);++tests;return;}for(int x=2;x<q;x++)if(!(used>>x&1)){beta[j]=x;assign(j+1,used|(1<<x));}};assign(3,0);return;}
 for(int z=0;z<=n&&z<q+1;z++)if(cnt[z]<3){c[i]=z;cnt[z]++;part(i+1,max(n,z+1));cnt[z]--;}};
 part(0,0);cout<<"q="<<q<<" d="<<d<<" projections="<<projections<<" partitions="<<partitions<<" normalized_colorings="<<tests<<" minimum_rank="<<minrank<<"\n";
}
