#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
constexpr int Q=4782969,N=Q-1,M=65535;
vector<int> lg(Q,-1), zech(N), power(N);
int pc[65536],rot[65536],minrot[65536],G[8][16];
int times_x(int a){int top=a/(Q/3);a=(a%(Q/3))*3;int a0=a%3,a1=a/3%3;return a-a0-3*a1+(a0+3-2*top%3)%3+3*((a1+3-top)%3);}
int mul(int a,int b){if(a<0||b<0)return -1;int s=a+b;return s>=N?s-N:s;}
int neg(int a){if(a<0)return -1;return a>=N/2?a-N/2:a+N/2;}
int sub(int a,int b){if(b<0)return a;if(a<0)return neg(b);int d=b-a;if(d<0)d+=N;return neg(mul(a,zech[d]));}
int divi(int a,int b){assert(b>=0);if(a<0)return -1;int d=a-b;return d<0?d+N:d;}
void setup(){int a=1;for(int e=0;e<N;e++){assert(a>0&&lg[a]<0);power[e]=a;lg[a]=e;a=times_x(a);}assert(a==1);for(int e=0;e<N;e++){int b=power[e],r=b%3;zech[e]=lg[b-r+(r+2)%3];}for(int m=0;m<=M;m++){pc[m]=__builtin_popcount((unsigned)m);rot[m]=(m&49152)|(((m&16383)<<1)&16383)|((m>>13)&1);}for(int m=0;m<=M;m++){int t=m;minrot[m]=m;for(int j=1;j<14;j++){t=rot[t];minrot[m]=min(minrot[m],t);}}int seed[]={1939052,4234040,2677345,1747317,2986293,502472,4211258,4622};for(int i=0;i<8;i++){int e=seed[i];for(int j=0;j<14;j++){G[i][j]=e;e=int(3LL*e%N);}G[i][14]=i==0?0:-1;G[i][15]=i==1?0:-1;}}
bool rank8(int a[8][8]){for(int j=0;j<8;j++){int r=j;while(r<8&&a[r][j]<0)r++;if(r==8)return false;if(r!=j)for(int k=j;k<8;k++)swap(a[r][k],a[j][k]);for(r=j+1;r<8;r++)if(a[r][j]>=0){int t=divi(a[r][j],a[j][j]);for(int k=j+1;k<8;k++)a[r][k]=sub(a[r][k],mul(t,a[j][k]));}}return true;}
void mds(){int n=0;for(int m=0;m<=M;m++)if(pc[m]==8){int A[8][8],j=0;for(int s=m;s;s&=s-1){int c=__builtin_ctz((unsigned)s);for(int i=0;i<8;i++)A[i][j]=G[i][c];j++;}assert(rank8(A));n++;}assert(n==12870);}
void systematic(){for(int j=0;j<8;j++){int r=j;while(r<8&&G[r][j]<0)r++;assert(r<8);for(int k=0;k<16;k++)swap(G[r][k],G[j][k]);int p=G[j][j];for(int k=0;k<16;k++)G[j][k]=divi(G[j][k],p);for(int i=0;i<8;i++)if(i!=j&&G[i][j]>=0){int t=G[i][j];for(int k=0;k<16;k++)G[i][k]=sub(G[i][k],mul(t,G[j][k]));}}for(int i=0;i<8;i++)for(int j=0;j<8;j++)assert(G[i][j]==(i==j?0:-1));}
bool canonical(array<int,4> a){sort(a.begin(),a.end());int first=a[0]==0?a[1]:a[0];for(int x:a)if(x&&minrot[x]<first)return false;array<int,4>b=a;for(int k=1;k<14;k++){bool match=false;for(int&x:b){x=rot[x];if(x==first)match=true;}if(match){auto c=b;sort(c.begin(),c.end());if(c<a)return false;}}return true;}
// Colors are relation vectors (1,0),(0,1),(1,1),(1,-1).
// Their kernel vectors are (0,1),(1,0),(1,-1),(1,1).
int coeff[4][4];
void coeffs(){int u[]={1,0,1,1},v[]={0,1,1,-1},s[]={0,1,1,1},t[]={1,0,-1,1};for(int r=0;r<4;r++)for(int l=0;l<4;l++){int a=(u[r]*s[l]+v[r]*t[l]+3)%3;coeff[r][l]=a==0?-1:a==1?0:N/2;}}
bool test(int a,int b,int c,int d){int color[16];int masks[]={a,b,c,d};for(int h=0;h<4;h++)for(int x=masks[h];x;x&=x-1)color[__builtin_ctz((unsigned)x)]=h;int A[8][8];for(int i=0;i<8;i++)for(int j=0;j<8;j++)A[i][j]=mul(coeff[color[i+8]][color[j]],G[j][i+8]);return rank8(A);}
int main(int argc,char**argv){setup();mds();systematic();coeffs();int shards=argc>1?atoi(argv[1]):1,shard=argc>2?atoi(argv[2]):0;assert(shards>0&&shard>=0&&shard<shards);long long count3=0,count4=0,all3=0,all4=0;
#pragma omp parallel for schedule(dynamic,16) reduction(+:count3,count4,all3,all4)
 for(int a=1;a<=M;a+=2){if(pc[a]>7||((a>>1)%shards)!=shard)continue;int R=M^a,lo=R&-R;for(int b=R;b;b=(b-1)&R){if(!(b&lo)||pc[b]>7)continue;int S=R^b;if(!S)continue;int lo2=S&-S;for(int c=S;c;c=(c-1)&S){if(!(c&lo2)||pc[c]>7)continue;int d=S^c;if(pc[d]>7)continue;if(d)all4++;else all3++;if(!canonical({a,b,c,d}))continue;assert(test(a,b,c,d));if(d)count4++;else count3++;}}}
 cout<<"q=3 k=14 shard "<<shard<<"/"<<shards<<" MDS=12870 all3="<<all3<<" all4="<<all4<<" orbit3="<<count3<<" orbit4="<<count4<<" PASS\n";
}
