#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <set>
#include <map>
#include <vector>
using namespace std;
using Arr=array<int,9>;
int mod(int x,int n){x%=n;return x<0?x+n:x;}
int enc(int x,int y){return mod(x,9)+9*mod(y,9);}
int ax(int x){return x%9;} int ay(int x){return x/9;}
int add(int a,int b){return enc(ax(a)+ax(b),ay(a)+ay(b));}
int sub(int a,int b){return enc(ax(a)-ax(b),ay(a)-ay(b));}
int scale(int a,int k){return enc(ax(a)*k,ay(a)*k);}
int low(int x){return ax(x)%3+3*(ay(x)%3);}
int high(int x){return ax(x)/3+3*(ay(x)/3);}
int lift(int x){return enc(x%3,x/3);}
int idx(int i,int j){return i+3*j;}
array<array<int,81>,81> ad,su;
int pop(int x){return __builtin_popcount((unsigned)x);}
array<int,9> fibs(const Arr&A,const Arr&B){
 array<int,9> m{};for(int a:A)for(int b:B){int d=su[a][b];m[low(d)]|=1<<high(d);}for(auto&v:m)v=pop(v);return m;
}
int sum(const array<int,9>&c){int s=0;for(int x:c)s+=x;return s;}
struct Line{int e,n;};
void cross(){
 uint64_t all=0,valid=0,eq=0,neq=0;int mn=81;map<array<int,3>,array<uint64_t,4>> stats;
 set<array<int,9>> eqprofile;
 Arr A{},B{};
 // u=e1, h=e1 or e2. k is any nonzero vector. In contrast with
 // the original author's h-fixed convention we always fix the step.
 for(int hh:{1,3})for(int kk=1;kk<9;kk++){
   int h=scale(lift(hh),3),k=scale(lift(kk),3);
   vector<Line> lines;
   for(int e=0;e<8;e++)for(int n=0;n<8;n++){
     int H=pop(n),E=pop(e);
     if(mod(1+(kk%3)*H-(hh%3)*E,3)==0 && mod((kk/3)*H-(hh/3)*E,3)==0)lines.push_back({e,n});
   }
   for(auto l0:lines)for(auto l1:lines)for(auto l2:lines)for(int z=0;z<9;z++){
     ++all; array<Line,3> ls{l0,l1,l2};
     int em=l0.e|(l1.e<<3)|(l2.e<<6),nm=l0.n|(l1.n<<3)|(l2.n<<6);
     if(em==0||em==511||nm==0||nm==511)continue;
     ++valid;
     for(int j=0;j<3;j++){
       B[idx(0,j)]=ad[enc(0,j)][j==2?scale(lift(z),3):0];
       for(int i=0;i<3;i++){
         int t=ad[B[idx(i,j)]][ad[1][((ls[j].n>>i)&1)?k:0]];
         t=su[t][((ls[j].e>>((i+1)%3))&1)?h:0];
         if(i<2)B[idx(i+1,j)]=t;else assert(t==B[idx(0,j)]);
         A[idx(i,j)]=ad[B[idx(i,j)]][((ls[j].e>>i)&1)?h:0];
       }
     }
     for(int i=0;i<9;i++)assert(low(A[i])==i&&low(B[i])==i);
     auto c=fibs(A,B);assert(c[0]==2&&c[1]==2);int n=sum(c);mn=min(mn,n);assert(n>=25);
     auto &st=stats[{hh,kk,0}];st[0]++;if(n==25){eq++;st[1]++;bool tr=find(c.begin(),c.end(),1)!=c.end();if(!tr){neq++;st[2]++;auto sorted=c;sort(sorted.begin(),sorted.end());eqprofile.insert(sorted);if(neq==1){cerr<<"first nontranslate equality A:";for(int v:A)cerr<<" "<<v;cerr<<" B:";for(int v:B)cerr<<" "<<v;cerr<<"\n";}}}
   }
 }
 assert(all==208494 && valid==202662 && mn==25 && eq==90 && neq==0);
 cout<<"cross all "<<all<<" valid "<<valid<<" min "<<mn<<" equality "<<eq<<" nontranslate "<<neq<<"\n";
 for(auto &[k,s]:stats)if(s[1])cout<<"h,k="<<k[0]<<","<<k[1]<<" valid "<<s[0]<<" eq "<<s[1]<<" neq "<<s[2]<<"\n";
 for(auto c:eqprofile){cout<<"eq nontranslate profile";for(int v:c)cout<<" "<<v;cout<<"\n";}
}
int main(){for(int i=0;i<81;i++)for(int j=0;j<81;j++){ad[i][j]=add(i,j);su[i][j]=sub(i,j);}cross();
 map<array<int,4>,uint64_t> hist;set<Arr> opt;
 const int freev[]={2,4,5,6,7,8};Arr A{};for(int i=0;i<9;i++)A[i]=lift(i);
 int mn=81;uint64_t tested=0;
 for(int m=0;m<531441;m++){int t=m;for(int i:freev){A[i]=ad[lift(i)][scale(lift(t%9),3)];t/=9;}auto c=fibs(A,A);int n=sum(c);mn=min(mn,n);assert(n>=25);tested++;if(n==25){array<int,4> p{c[1],c[3],c[4],c[7]};sort(p.begin(),p.end());hist[p]++;opt.insert(A);}}
 assert(tested==531441 && mn==25 && opt.size()==54 && hist.size()==1 && (hist.begin()->first==array<int,4>{2,2,4,4}));
 cout<<"diagonal tested "<<tested<<" min "<<mn<<" optimal "<<opt.size()<<"\n";
 for(auto&[p,k]:hist){for(int v:p)cout<<v<<" ";cout<<": "<<k<<"\n";}
 // Generate normalized affine-equivalence orbits of optimal sections.
 auto norm=[](Arr a){int h0=a[0];for(int&i:a)i=su[i][h0];int h1=su[a[1]][1],h3=su[a[3]][9];for(int i=0;i<9;i++)a[i]=su[a[i]][ad[scale(h1,i%3)][scale(h3,i/3)]];return a;};
 auto orbit=[&](const Arr&b){set<Arr> o;for(int a=0;a<9;a++)for(int c=0;c<9;c++)if(mod((a%3)*(c/3)-(a/3)*(c%3),3)!=0){int u=lift(a),v=lift(c);Arr q{};for(int x:b){int y=ad[scale(u,ax(x))][scale(v,ay(x))];q[low(y)]=y;}for(int k=0;k<9;k++){Arr r{};for(int x:q){int y=su[x][q[k]];r[low(y)]=y;}o.insert(norm(r));}}return o;};
 int norb=0;while(!opt.empty()){Arr rep=*opt.begin();auto o=orbit(rep);size_t n=0;for(const Arr&r:o)n+=opt.erase(r);assert(n==o.size());assert((rep==Arr{0,1,2,9,10,11,18,19,20}));cout<<"orbit "<<++norb<<" size "<<n<<" rep";for(int x:rep)cout<<" "<<x;cout<<"\n";}assert(norb==1);
}
