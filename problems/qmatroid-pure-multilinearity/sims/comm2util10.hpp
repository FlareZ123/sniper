#define main moment_main
#include "moment10.cpp"
#undef main
#include <map>
int deg(int x){return x?31-__builtin_clz(x):-1;}
int rem(int a,int b){while(deg(a)>=deg(b))a^=b<<(deg(a)-deg(b));return a;}
vector<int> polys(){vector<int> v;for(int p=129;p<256;p+=2){bool ok=true;for(int d=1;d<=3;d++)for(int q=1<<d;q<1<<(d+1);q++)if(!rem(p,q))ok=false;if(ok)v.push_back(p);}assert(v.size()==18);return v;}
Mat r1(int u,int v){Mat b=0;for(int j=0;j<7;j++)if(v>>j&1)b|=Mat(u)<<(7*j);return b;}
bool good3(Mat A,Mat B){for(int w=1;w<128;w++){int a=act(A,w),b=act(B,w);if(b==0||b==w||b==a||b==(w^a))return false;}return true;}
vector<Mat> linearKernel(const vector<Poly>&bs){vector<Mat> ks;for(int f=0;f<N;f++)if(bs[f].none()){Mat x=Mat(1)<<f;for(int i=0;i<N;i++)if(bs[i].any()){bool v=false;for(int j=0;j<i;j++)if(bs[i][j]&&(x>>j&1))v=!v;if(v)x|=Mat(1)<<i;}ks.push_back(x);}for(Mat x:ks)for(int i=0;i<N;i++)if(bs[i].any())assert(!eval(bs[i],x));return ks;}
struct AdInverse{
 array<Mat,49> image{},pre{};
 AdInverse(Mat A){int r=0;for(int i=0;i<49;i++){Mat x=Mat(1)<<i,z=mul(A,x)^mul(x,A);for(int j=48;j>=0;j--)if(z>>j&1){if(image[j]){z^=image[j];x^=pre[j];}else{image[j]=z;pre[j]=x;r++;break;}}}assert(r==42);}
 Mat solve(Mat z)const{Mat x=0;for(int j=48;j>=0;j--)if(z>>j&1){assert(image[j]);z^=image[j];x^=pre[j];}assert(z==0);return x;}
};
