// Independent exact finite checks for F13 weighted mass104 proof.
#include <algorithm>
#include <cassert>
#include <functional>
#include <iostream>
#include <numeric>
#include <set>
#include <vector>
using namespace std;using V=vector<int>;using VV=vector<V>;
const int p=13;int pw[p][13],iv[p];int mod(int x){return (x%13+13)%13;}int inv(int x){assert(x>0&&x<p);return iv[x];}bool sq(int x){return !x||pw[x][6]==1;}int ev(const V& a,int x){int y=0;for(auto i=a.rbegin();i!=a.rend();i++)y=mod(y*x+*i);return y;}
void setup(){for(int x=0;x<p;x++){pw[x][0]=1;for(int j=1;j<=12;j++)pw[x][j]=mod(pw[x][j-1]*x);iv[x]=pw[x][11];}}
V mul(const V& a,const V& b){V c(a.size()+b.size()-1);for(int i=0;i<(int)a.size();i++)for(int j=0;j<(int)b.size();j++)c[i+j]=mod(c[i+j]+a[i]*b[j]);return c;}
int coef(const V& a,int i){return i<(int)a.size()?a[i]:0;}
int coeffCyc(const V&a,int i){int z=0;for(int j=i;j<(int)a.size();j+=12)z+=a[j];return mod(z);}
void enumerate(int n,V& a,const function<void(const V&)>& f){if((int)a.size()==n){f(a);return;}for(int x=0;x<13;x++){a.push_back(x);enumerate(n,a,f);a.pop_back();}}
set<V> classic;V f(13);long long raw=0;int d6=0,d7=0,constant=0;
void profile(){raw++;int m[7]={};for(int d=1;d<=6;d++){for(int x=0;x<13;x++)m[d]+=f[x]*pw[x][d];m[d]=mod(-m[d]);if(d<=4&&m[d])return;}int pairs=0;for(int x:f)pairs+=x*(x-1)/2;if(m[5]){assert(pairs>=14);d7++;}else if(m[6]){assert(classic.count(f)&&pairs>=6);d6++;}else{assert(f==V(13,1));constant++;}}
void rec(int i,int rem){if(i==13){if(!rem)profile();return;}for(int x=0;x<=min(rem,12);x++){f[i]=x;rec(i+1,rem-x);}}
void rangeCheck(){for(int a=0;a<13;a++)for(int sgn:{1,-1})for(int b:{1,7}){V f;for(int x=0;x<13;x++)f.push_back(mod(b*(1+sgn*pw[mod(x-a)][6])));classic.insert(f);}rec(0,13);assert(constant==1&&d6==52);cout<<"range "<<raw<<" degree6 "<<d6<<" degree7 "<<d7<<"\n";for(int c:{6,7})for(int d=0;d<13;d++){int mass=0;for(int x=0;x<13;x++)mass+=mod(d+c*pw[x][6]);if(mass<=26)assert((mass==13&&d==7)||(mass==26&&d==8));}}
V weights(const V& z){V w;for(int x:z){int d=1;for(int y:z)if(x!=y)d=mod(d*(x-y));w.push_back(inv(d));}return w;}
int allowed(int x){return x==0||x==1||x==12||x==6||x==7;}
int rank2cases=0,rank2nonzero=0,negative2=0,negative2vectors=0,splitChecks=0;
void slope(V z){V w=weights(z);VV patterns;for(int a=0;a<13;a++)for(int b=0;b<13;b++)if(a||b){V v;bool ok=true;for(int i=0;i<8;i++){int c=mod(w[i]*(a+b*z[i]));v.push_back(c);ok&=allowed(c);}if(ok)patterns.push_back(v);}assert(patterns.size()<=2);if(patterns.size()==2)for(int i=0;i<8;i++)assert(mod(patterns[0][i]+patterns[1][i])==0);if(!patterns.empty())rank2nonzero++;rank2cases++;
 bool sameSq=true,sameCube=true;for(int x:w){int q=mod(x*inv(w[0]));sameSq&=sq(q);sameCube&=pw[q][4]==1;}assert(!sameSq);
 if(sameCube){negative2++;VV roots;for(int x:w){V a;for(int c=1;c<13;c++)if(pw[c][3]==mod(x*inv(w[0])))a.push_back(c);assert(a.size()==3);roots.push_back(a);}V C={1};function<void(int)> search=[&](int i){if(i==8){negative2vectors++;bool good=true;for(int a=0;a<=2;a++){int s=0;for(int j=0;j<8;j++)s+=pw[z[j]][a]*C[j];good&=!mod(s);}for(int a=0;a<=4;a++){int s=0;for(int j=0;j<8;j++)s+=pw[z[j]][a]*pw[C[j]][2];good&=!mod(s);}assert(!good);return;}for(int c:roots[i]){C.push_back(c);search(i+1);C.pop_back();}};search(1);}
 for(int l=0;l<=13;l++){V L,C;bool ok=true;for(int i=0;i<8;i++){int y=l==13?z[i]:mod(1+l*z[i]);if(!y){ok=false;break;}L.push_back(y);C.push_back(mod(w[i]*y));}if(!ok)continue;for(int b=0;b<13;b++){splitChecks++;bool good=true;for(int a=0;a<=3;a++){int s=0;for(int i=0;i<8;i++){int B=l==0?mod(b*pw[z[i]][2]):mod(b*inv(L[i]));int x=mod(pw[C[i]][3]+3*pw[B][2]*C[i]);s+=pw[z[i]][a]*x;}good&=!mod(s);}assert(!good);}}
}
void slopes(){for(int m=0;m<8192;m++)if(__builtin_popcount((unsigned)m)==8){V z;for(int x=0;x<13;x++)if(m>>x&1)z.push_back(x);slope(z);}assert(rank2cases==1287);cout<<"all finite 8-subsets "<<rank2cases<<" nonzero rank2 "<<rank2nonzero<<" pure -2 "<<negative2<<" vectors "<<negative2vectors<<" split checks "<<splitChecks<<"\n";}
void characters(){V a;set<V> squares2,squares4;enumerate(3,a,[&](const V& q){V z=mul(q,q);squares4.insert(z);if(q[2]==0)squares2.insert(V(z.begin(),z.begin()+3));});int c1=0,c2=0,c3=0;enumerate(5,a,[&](const V& d){int zeros=0;for(int s=1;s<13;s++){int x=ev(d,s);if(!sq(x))return;zeros+=!x;}if(zeros<=3){c1++;assert(squares4.count(d));}});enumerate(3,a,[&](const V& d){bool all=true;for(int s=0;s<13;s++)all&=sq(ev(d,s));if(all){c3++;assert(squares2.count(d));}if(!sq(d[0]))return;for(int c:{1,12}){bool yes=true;for(int s=1;s<13;s++)if(pw[s][6]==c)yes&=sq(ev(d,s));if(yes){c2++;assert(squares2.count(d)||(d[0]==0&&d[2]==0));}}});for(int a=0;a<13;a++)for(int b=0;b<13;b++)if(a!=b){int n=0;for(int t=0;t<13;t++)n+=pw[mod(t+a)][6]==12&&pw[mod(t+b)][6]==1;assert(n==3);}cout<<"character tests "<<c1<<" "<<c2<<" "<<c3<<"\n";}
void locals(){int n=0;for(int a=0;a<13;a++)for(int b=0;b<13;b++){int c=mod(-a*b),d=mod(a*a*b-b*b*7),e=mod(-a*d-b*c);V R={1,a,b,c,d,e};V R2=mul(R,R),R3=mul(R2,R),R4=mul(R2,R2);if(coef(R3,10)||coef(R3,11)||mod(coef(R4,5)+coef(R4,17)))continue;n++;assert(b==0||b==mod(6*a*a));if(b==0)assert(R==V({1,a,0,0,0,0}));else{V rr={1,1,6,7,1,9};for(int i=0;i<6;i++)assert(R[i]==mod(rr[i]*pw[a][i]));}}
 V R={1,1,6,7,1,9},R2=mul(R,R);int A=mod(-coef(R2,6)*7),B=mod(-(coef(R2,7)+2*A)*7);V z(12);z[0]=A;z[1]=B;for(int i=0;i<6;i++)z[6+i]=R[i];assert(coeffCyc(mul(mul(z,z),z),6)==1);cout<<"local families "<<n<<" complex cube PASS\n";
}
void excess(){V a(7);int count=0;function<void(int,int)> search=[&](int i,int left){if(i==7){int I=accumulate(a.begin()+1,a.end(),0),S=0,E=0;for(int j=1;j<=6;j++){S+=j*a[j];E+=j*(7-j)*a[j];}if(S>216||(216-S)%7)return;int F=(216-S)/7;if((216+E)%13)return;for(int j=1;j<=6;j++)if(a[j]&&mod(16-2*j)*max(0,15-I)>F)return;for(int J:{0,2,4,6}){int t=16+J-(216+E)/13;if(t<0||t%2)continue;count++;assert(a==V({0,9,0,0,0,1,1})&&F==28&&I==11&&E==70&&J==6); }return;}int c=i*(7-i);for(a[i]=0;a[i]*c<=left;a[i]++)search(i+1,left-a[i]*c);};search(1,70);assert(count==1);cout<<"excess8 unique PASS\n";}
int main(){setup();rangeCheck();slopes();characters();locals();excess();cout<<"WEIGHTED104 REVIEW EXACT PASS\n";}
