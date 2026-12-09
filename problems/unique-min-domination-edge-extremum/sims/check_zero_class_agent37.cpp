// Exact finite diagnostic for the zero-excess equality classification.
// g++ -O3 -std=c++17 -Wall -Wextra -pedantic check_zero_class.cpp -o check_zero_class
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;using Mask=uint32_t;
int owner(int x){return x<2?0:1;}
int label(int x){return x<2?x:x-2;}
int rowbit(int x){return x<2?x:(x-4)/2;}
int colbit(int x){return x<4?x-2:(x-4)%2;}
int transpose(int x){return x<2?x+2:x<4?x-2:4+2*colbit(x)+rowbit(x);}
bool rectangle_condition(int a,int b,const vector<int>&s,const vector<int>&X,const vector<int>&Y){
 (void)a;
 for(int i:X)for(int h:X)if(i<h)for(int j:Y)for(int l:Y)if(j<l){int A=s[i*b+j],B=s[i*b+l],C=s[h*b+j],D=s[h*b+l];
   if(!(A<2&&B<2&&A==B)&&!(C<2&&D<2&&C==D)&&!(A>=2&&A<4&&C==A)&&!(B>=2&&B<4&&D==B))return false;
 }return true;
}
bool predicted(int a,int b,const vector<int>&s){
 vector<int>ax(a),by(b);for(int i=0;i<a;++i)for(int j=0;j<b;++j)if(s[i*b+j]>=4){ax[i]=1;by[j]=1;}
 vector<int>X0,X1,Y0,Y1;for(int i=0;i<a;++i)(ax[i]?X0:X1).push_back(i);for(int j=0;j<b;++j)(by[j]?Y0:Y1).push_back(j);
 if(X0.empty())return rectangle_condition(a,b,s,X1,Y1);
 for(int i=0;i<a;++i)for(int j=0;j<b;++j){int x=s[i*b+j];if(ax[i]&&by[j]){if(x<4)return false;}else if(ax[i]){if(x>=2)return false;}else if(by[j]){if(x<2||x>=4)return false;}}
 if(!X1.empty()&&!Y1.empty()){
   for(int i:X0){int bit=rowbit(s[i*b]);for(int j=1;j<b;++j)if(rowbit(s[i*b+j])!=bit)return false;}
   for(int j:Y0){int bit=colbit(s[j]);for(int i=1;i<a;++i)if(colbit(s[i*b+j])!=bit)return false;}
   return rectangle_condition(a,b,s,X1,Y1);
 }
 if(!X1.empty()){
   vector<int>st(a*b);for(int i=0;i<a;++i)for(int j=0;j<b;++j)st[j*a+i]=transpose(s[i*b+j]);return predicted(b,a,st);
 }
 // X all active; row-label columns have diameter <=1, active col-label rows diameter <=1.
 for(int j=0;j<b;++j)for(int l=j+1;l<b;++l){int dist=0;for(int i=0;i<a;++i)dist+=rowbit(s[i*b+j])!=rowbit(s[i*b+l]);if(dist>1)return false;}
 for(int i=0;i<a;++i)for(int h=i+1;h<a;++h){int dist=0;for(int j:Y0)dist+=colbit(s[i*b+j])!=colbit(s[h*b+j]);if(dist>1)return false;}
 for(int j:Y0){bool variable=false;for(int i=1;i<a;++i)variable|=colbit(s[i*b+j])!=colbit(s[j]);if(variable)for(int l:Y1)for(int i=0;i<a;++i)if(rowbit(s[i*b+j])!=rowbit(s[i*b+l]))return false;}
 if(a>=2)for(int j:Y1)for(int l:Y1)for(int i=0;i<a;++i)if(rowbit(s[i*b+j])!=rowbit(s[i*b+l]))return false;
 return true;
}
bool unique_dom(int a,int b,const vector<int>&s){
 int k=a+b,n=3*k;vector<Mask>N(n);for(int i=0;i<n;++i)N[i]=1u<<i;
 auto edge=[&](int i,int j){N[i]|=1u<<j;N[j]|=1u<<i;};
 for(int i=0;i<k;++i)for(int r=1;r<=2;++r)edge(3*i,3*i+r);
 for(int i=0;i<a;++i)for(int j=0;j<b;++j){int x=s[i*b+j];if(x>=4)edge(3*i,3*(a+j));
    for(int r=0;r<2;++r)for(int c=0;c<2;++c){bool present=x<2?r!=x:x<4?c!=x-2:r!=(x-4)/2&&c!=(x-4)%2;if(present)edge(3*i+1+r,3*(a+j)+1+c);}}
 Mask D=0;for(int i=0;i<k;++i)D|=1u<<(3*i);Mask goal=(1u<<n)-1;
 auto dom=[&](Mask S){Mask cov=0;while(S){int i=__builtin_ctz(S);cov|=N[i];S&=S-1;}return cov==goal;};
 int lim=1;for(int i=0;i<k;++i)lim*=3;
 for(int code=1;code<lim;++code){int v=code;Mask S=0;for(int i=0;i<k;++i){S|=1u<<(3*i+v%3);v/=3;}if(dom(S))return false;}
 for(Mask S=(1u<<k)-1;S<=goal;){if(S!=D&&dom(S))return false;Mask low=S&(-S),r=S+low;if(r>goal||!r)break;S=r|(((r^S)>>2)/low);}
 return true;
}
struct Search{
 int a,b,aa,bb;vector<vector<int>>opts;vector<int>s;long long total=0,unique=0;
 Search(int a_,int b_,int aa_,int bb_):a(a_),b(b_),aa(aa_),bb(bb_){
   for(int i=0;i<a;++i)for(int j=0;j<b;++j){if(aa<0)opts.push_back({0,1,2,3,4,5,6,7});else if(i<aa&&j<bb)opts.push_back({4,5,6,7});else if(i<aa)opts.push_back({0,1});else if(j<bb)opts.push_back({2,3});else opts.push_back({0,1,2,3});}
   s.resize(a*b);
 }
 void rec(int t){if(t==a*b){++total;bool p=predicted(a,b,s),d=unique_dom(a,b,s);if(p!=d){cerr<<"MISMATCH a="<<a<<" b="<<b<<" aa="<<aa<<" bb="<<bb<<" pred="<<p<<" actual="<<d<<" s=";for(int x:s)cerr<<x;cerr<<endl;abort();}unique+=d;return;}
   for(int x:opts[t]){s[t]=x;rec(t+1);}}
 void run(){rec(0);cout<<"a="<<a<<" b="<<b<<" aa="<<aa<<" bb="<<bb<<" total="<<total<<" unique="<<unique<<" PASS"<<endl;}
};
int main(){Search(2,2,-1,-1).run();for(int a=1;a<=3;++a)for(int b=a;b<=3;++b){Search(a,b,0,0).run();for(int aa=1;aa<=a;++aa)for(int bb=1;bb<=b;++bb)Search(a,b,aa,bb).run();}}
