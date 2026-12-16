// Exact candidate enumeration for 2 <= s <= 1,000,000.
#include <iostream>
#include <vector>
#include <map>
#include <cmath>
#include <cstdlib>
using namespace std; using ll=long long; using I=__int128_t;
vector<int> spf;
void fac(int x,int mult,map<int,int>&f){while(x>1){int p=spf[x];int e=0;while(x%p==0){x/=p;++e;}f[p]+=mult*e;}}
void scan(int s, const vector<pair<int,int>>&f,int i,ll d,long long&count,long long&hit){
 if(d>=s-1)return;
 if(i<(int)f.size()){auto[p,e]=f[i];for(int j=0;j<=e&&d<s-1;j++,d*=p)scan(s,f,i+1,d,count,hit);return;}
 if((s-1-d)&1)return;
 ll z=(s-1-d)/2,m=s-1-z;
 I num=(I)z*(s-z)*(z+1);I den=(I)d*s;if(num%den)return;
 I t=num/den;if(t<1)return;
 I k=(I)s*(t+1);I a=s-1;I D=(2*a-m)*(2*a-m)-4*(a*a-2*k+s-m*(2*a-m));
 if(D<0)abort();
 ll q=sqrtl((long double)D);while((I)q*q<D)++q;while((I)q*q>D)--q;
 ++count;if((I)q*q==D&&(2*(s-1)-m-q)%2==0){++hit;cout<<"split s="<<s<<" t="<<(ll)t<<" m="<<m<<" D="<<(ll)D<<" roots "<<(2*(s-1)-m-q)/2<<","<<m<<","<<(2*(s-1)-m+q)/2<<endl;}
}
int main(int argc,char**argv){int N=argc>1?atoi(argv[1]):1000000;if(N<2||N>1000000)return 1;spf.resize(N+2);for(int i=2;i<=N+1;i++)if(!spf[i]){spf[i]=i;if((ll)i*i<=N+1)for(ll j=(ll)i*i;j<=N+1;j+=i)if(!spf[j])spf[j]=i;}
long long count=0,hit=0;for(int s=2;s<=N;s++){map<int,int>f;fac(s-1,1,f);fac(s+1,2,f);vector<pair<int,int>>v(f.begin(),f.end());scan(s,v,0,1,count,hit);if(s%100000==0)cerr<<s<<" tested roots "<<count<<", hits "<<hit<<endl;}cout<<"s<= "<<N<<", candidates "<<count<<", split "<<hit<<endl;if(N==1000000&&(count!=251950||hit!=1))return 2;}
