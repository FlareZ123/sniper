// Reuse the prior exact rank-four Laplacian determinant and residual data.
#define main unused_graphic_main
#include "check_graphic_rank4.cpp"
#undef main
bool missing[100]={};
void test_missing(int sq){
 int d[5]={};for(int i=0;i<10;i++){d[E[i][0]]+=u[i];d[E[i][1]]+=u[i];}
 int t=2*sq-b*b;for(int z:d)t+=z*z;if(t>36)return;
 int a=-*min_element(u.begin(),u.end());
 if(a>=0&&10*a+b>=4&&poly(b,a)==trees(u,a))missing[10*a+b]=true;
}
void missing_rec(int i,int rem,int sq,int cap){
 if(i==9){if(sq+rem*rem<=cap){u[i]=rem;test_missing(sq+rem*rem);}return;}
 int left=9-i;
 for(int x=-6;x<=6;x++){int ns=sq+x*x;if(ns>cap)continue;int nr=rem-x;if(nr*nr>left*(cap-ns))continue;u[i]=x;missing_rec(i+1,nr,ns,cap);}
}
int main(){
 for(b=0;b<10;b++)missing_rec(0,b,0,18+b*b/10);
 for(int n=0;n<100;n++)assert(missing[n]==(4<=n&&n<=9));
 cout<<"Missing-edge optimal sizes: 4,5,6,7,8,9\n";
}
