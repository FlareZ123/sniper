#include <bits/stdc++.h>
using namespace std;using U=uint64_t;using W=__uint128_t;
U c=3;vector<int> spf;
U mulmod(U a,U b,U m){return (W)a*b%m;}
U powmod(U a,U b,U m){U r=1;for(;b;b>>=1,a=mulmod(a,a,m))if(b&1)r=mulmod(r,a,m);return r;}
bool prime(U n){if(n<2)return false;if(n<spf.size())return spf[n]==n;for(U p:{2,3,5,7,11,13,17,19,23,29,31,37})if(n%p==0)return n==p;U d=n-1,s=__builtin_ctzll(d);d>>=s;for(U a:{2ULL,325ULL,9375ULL,28178ULL,450775ULL,9780504ULL,1795265022ULL}){if(a%n==0)continue;U x=powmod(a%n,d,n);if(x==1||x==n-1)continue;bool ok=false;for(U i=1;i<s;i++){x=mulmod(x,x,n);if(x==n-1){ok=true;break;}}if(!ok)return false;}return true;}
U rng=1234567;U rand64(){rng^=rng<<13;rng^=rng>>7;rng^=rng<<17;return rng;}
U rho(U n){for(U p:{2,3,5,7,11,13,17,19,23,29,31,37})if(n%p==0)return p;for(;;){U y=rand64()%(n-1)+1,k=rand64()%(n-1)+1,x=0,ys=0,g=1,r=1;auto f=[&](U x){return (mulmod(x,x,n)+k)%n;};while(g==1){x=y;for(U i=0;i<r;i++)y=f(y);for(U j=0;j<r&&g==1;j+=128){ys=y;U q=1;for(U i=0;i<min<U>(128,r-j);i++){y=f(y);q=mulmod(q,x>y?x-y:y-x,n);}g=gcd(q,n);}r*=2;}if(g==n){do{ys=f(ys);g=gcd(x>ys?x-ys:ys-x,n);}while(g==1);}if(g!=n)return g;}}
void factor(U n,vector<U>& fs){if(n==1)return;if(n<spf.size()){while(n>1){U p=spf[n];fs.push_back(p);n/=p;}return;}if(prime(n)){fs.push_back(n);return;}U d=rho(n);factor(d,fs);factor(n/d,fs);}
int leg(U a,U p){U x=powmod(a%p,(p-1)/2,p);return x==1?1:x==p-1?-1:0;}
struct Q {U a,b;};
Q T(U n,U p){Q x{1,0},y{1,1};auto m=[&](Q u,Q v){return Q{(U)(((W)u.a*v.a+(W)c*u.b*v.b)%p),(U)(((W)u.a*v.b+(W)u.b*v.a)%p)};};auto D=[&](Q u){Q v=m(u,u);return Q{(2*v.a+p-1)%p,2*v.b%p};};auto O=[&](Q u,Q v){Q w=m(u,v);return Q{(2*w.a+p-1)%p,(2*w.b+p-1)%p};};if(!n)return x;for(int b=63-__builtin_clzll(n);b>=0;b--){Q z=O(x,y);if(n>>b&1){x=z;y=D(y);}else{x=D(x);y=z;}}return x;}
bool isone(Q q){return q.a==1&&q.b==0;}bool isx(Q q){return q.a==1&&q.b==1;}bool isbar(Q q,U p){return q.a==1&&q.b==p-1;}
U order(U p){int s=leg((c*(c+ p-4))%p,p);if(s==0)abort();U d=p*p-s;vector<U>fs;if(s==1){factor(p-1,fs);factor(p+1,fs);}else factor(d,fs);sort(fs.begin(),fs.end());fs.erase(unique(fs.begin(),fs.end()),fs.end());if(!isone(T(d,p)))abort();for(U f:fs)while(d%f==0&&isone(T(d/f,p)))d/=f;return d;}
bool local(U m,U p,int s){Q x=T(m,p);return s==-1?isx(x):isbar(x,p);}
int main(int argc,char**argv){if(argc<4){cerr<<"c low_r high_r [positive_discriminant_only]\n";return 1;}c=stoull(argv[1]);U lo=stoull(argv[2]),hi=stoull(argv[3]);if(hi>1000000000||c>1000000000||lo>hi||hi<3)abort();bool plus=argc>4;spf.resize(hi+2);for(U i=2;i<spf.size();i++)if(!spf[i]){spf[i]=i;if(i*i<spf.size())for(U j=i*i;j<spf.size();j+=i)if(!spf[j])spf[j]=i;}U checked=0,products=0,semiprimes=0,firstpass=0,maxindex=0;for(U r=max<U>(3,lo);r<=hi;r++)if(prime(r)&&leg(c,r)==-1){if(r==c||((c+r-4)%r)==0)abort();if(plus&&leg(c*((c+r-4)%r)%r,r)!=1)continue;U L=order(r), cap=(r-2)*(r-2);maxindex=max(maxindex,cap/L);for(U k=1;k<=cap/L+1;k++)for(int sg:{-1,1}){U m=k*L+sg;if(m<15||m>cap||m%2==0||m%c==0)continue;++products;
 if(prime(m))continue;U p=rho(m),q=m/p;if(p>q)swap(p,q);if(p<3||p==q||q>=r||!prime(p)||!prime(q))continue;int s=leg(c,p);if(s==0||leg(c,q)!=s)continue;++semiprimes;
 if(!local(q*r,p,s))continue;++firstpass; if(!local(p*r,q,s))continue;
 cout<<"HIT c="<<c<<" p="<<p<<" q="<<q<<" r="<<r<<" L="<<L<<" s="<<s<<endl;
 }++checked;if(checked%10000==0)cerr<<"PROGRESS r="<<r<<" checked="<<checked<<" products="<<products<<" semiprimes="<<semiprimes<<" firstpass="<<firstpass<<" maxindex="<<maxindex<<'\n';}
cerr<<"DONE c="<<c<<" lo="<<lo<<" hi="<<hi<<" positive_discriminant_only="<<plus<<" checked="<<checked<<" products="<<products<<" semiprimes="<<semiprimes<<" firstpass="<<firstpass<<" maxindex="<<maxindex<<'\n';}
