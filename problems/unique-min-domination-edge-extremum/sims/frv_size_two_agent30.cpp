#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <utility>
#include <vector>
using namespace std;
using U=uint32_t;
int pc(U x){return __builtin_popcount(x);}
struct Graph{
 int a,b,r,n;vector<U>N;
 Graph(int A,int B,int R):a(A),b(B),r(R),n(A+B+R+2),N(n){}
 int A(int i)const{return 2+i;}int B(int j)const{return 2+a+j;}int C(int j)const{return 2+a+b+j;}
 void edge(int i,int j){N[i]|=1u<<j;N[j]|=1u<<i;}
 bool adj(int i,int j)const{return N[i]>>j&1;}
 int edges()const{int s=0;for(U x:N)s+=pc(x);return s/2;}
 bool unique()const{for(int i=0;i<n;++i)for(int j=i+1;j<n;++j)if(bool(N[i]&N[j])!=(i!=0||j!=1))return false;return true;}
 U missA(int c)const{return (N[C(c)]>>2)&((1u<<a)-1);}
 U missB(int c)const{return (N[C(c)]>>(2+a))&((1u<<b)-1);}
};
int classify(const Graph&G){
 int a=G.a,b=G.b,r=G.r;
 if(G.edges()!=2*G.n-3)return 0;
 int m=0;for(int i=0;i<a;++i)for(int j=0;j<b;++j)m+=G.adj(G.A(i),G.B(j));
 for(int i=0;i<r;++i)for(int j=i+1;j<r;++j)if(G.adj(G.C(i),G.C(j)))return 0;
 if(G.adj(0,1)){
   // T: A-star and two B vertices (symmetry handled by a>=b)
   if(b==2&&m==2){
     for(int c=0;c<a;++c){
       bool ok=true;
       for(int i=0;i<a;++i)for(int j=i+1;j<a;++j)if(G.adj(G.A(i),G.A(j))!=(i==c||j==c))ok=false;
       for(int i=0;i<a;++i)for(int j=0;j<2;++j)if(G.adj(G.A(i),G.B(j))!=(i==c))ok=false;
       for(int i=0;i<r;++i)if(G.missA(i)!=(1u<<c)||pc(G.missB(i))!=1)ok=false;
       if(ok&&G.adj(G.B(0),G.B(1)))return 1;
     }
     if(a==2)for(int c=0;c<2;++c){
       bool ok=true;
       for(int i=0;i<2;++i)for(int j=0;j<2;++j)if(G.adj(G.A(i),G.B(j))!=(j==c))ok=false;
       for(int i=0;i<r;++i)if(pc(G.missA(i))!=1||G.missB(i)!=(1u<<c))ok=false;
       if(ok&&G.adj(G.A(0),G.A(1))&&G.adj(G.B(0),G.B(1)))return 1;
     }
   }
   if(a==2&&b==2&&m==0&&r==1&&G.missA(0)==3&&G.missB(0)==3&&G.adj(G.A(0),G.A(1))&&G.adj(G.B(0),G.B(1)))return 2;
   return 0;
 }
 if(a==2&&b==2&&G.adj(G.A(0),G.A(1))&&G.adj(G.B(0),G.B(1))){
   if(m==3){
     for(int i=0;i<r;++i){
       U x=G.missA(i),y=G.missB(i);
       if(pc(x)!=1||pc(y)!=1||!G.adj(G.A(__builtin_ctz(x)),G.B(__builtin_ctz(y))))return 0;
       for(int j=0;j<i;++j)if(!(x&G.missA(j))&&!(y&G.missB(j)))return 0;
     }return 3;
   }
   if(m==2){
     for(int i=0;i<2;++i)if(G.adj(G.A(i),G.B(0))+G.adj(G.A(i),G.B(1))!=1)return 0;
     for(int j=0;j<2;++j)if(G.adj(G.A(0),G.B(j))+G.adj(G.A(1),G.B(j))!=1)return 0;
     int sp=-1,regular=-1;
     for(int i=0;i<r;++i){
       int d=pc(G.missA(i))+pc(G.missB(i));
       if(d==3){if(sp>=0)return 0;sp=i;}
       else if(d==2){
         if(!G.adj(G.A(__builtin_ctz(G.missA(i))),G.B(__builtin_ctz(G.missB(i)))))return 0;
         if(regular>=0&&(G.missA(i)!=G.missA(regular)||G.missB(i)!=G.missB(regular)))return 0;
         regular=i;
       }else return 0;
     }
     if(sp<0||regular<0)return 0;
     if(G.missA(sp)==3&&G.missB(sp)!=G.missB(regular))return 4;
     if(G.missB(sp)==3&&G.missA(sp)!=G.missA(regular))return 4;
   }
 }
 if(a==4&&b==2&&r==0&&m==4&&G.adj(G.B(0),G.B(1))){
   int v[4];int count[2]={0,0};
   for(int i=0;i<4;++i){
     int x=G.adj(G.A(i),G.B(0)),y=G.adj(G.A(i),G.B(1));
     if(x+y!=1)return 0;
     v[i]=y;++count[y];
   }
   if(count[0]!=2||count[1]!=2)return 0;
   for(int i=0;i<4;++i)for(int j=i+1;j<4;++j)if(G.adj(G.A(i),G.A(j))!=(v[i]==v[j]))return 0;
   return 5;
 }
 return 0;
}
struct Pr{vector<pair<int,int>>edges;};
vector<Pr> privates(int n){
 vector<pair<int,int>> pairs;for(int i=0;i<n;++i)for(int j=i+1;j<n;++j)pairs.push_back({i,j});
 vector<Pr> out;
 for(U mask=0;mask<(1u<<pairs.size());++mask){
   U covered=0;Pr p;
   for(int j=0;j<(int)pairs.size();++j)if(mask>>j&1){
     auto[a,b]=pairs[j];covered|=(1u<<a)|(1u<<b);p.edges.push_back({a,b});
   }
   if(pc(covered)==n)out.push_back(p);
 }
 return out;
}
int main(){
 vector<vector<Pr>>P(7);for(int i=2;i<=6;++i)P[i]=privates(i);
 long long tested=0,yes=0,families[6]={};
 for(int n=6;n<=10;++n){
   long long start=tested,oldyes=yes;
   for(int a=2;a<=n-4;++a)for(int b=2;b<=a&&a+b<=n-2;++b){
     int r=n-2-a-b;
     vector<pair<U,U>>options;
     for(U x=1;x<(1u<<a);++x)for(U y=1;y<(1u<<b);++y)options.push_back({x,y});
     vector<pair<int,int>>holes;for(int i=0;i<r;++i)for(int j=i+1;j<r;++j)holes.push_back({i,j});
     vector<vector<U>> masks(a*b+1);
     for(U z=0;z<(1u<<(a*b));++z)masks[pc(z)].push_back(z);
     vector<vector<U>> hm(holes.size()+1);
     for(U z=0;z<(1u<<holes.size());++z)hm[pc(z)].push_back(z);
     for(auto&pa:P[a])for(auto&pb:P[b])for(int e=0;e<=1;++e){
       int remain=2*n-3-a-b-e-pa.edges.size()-pb.edges.size()-2*r;
       if(remain<0)continue;
       Graph g(a,b,r);
       if(e)g.edge(0,1);
       for(int i=0;i<a;++i)g.edge(1,g.A(i));
       for(int i=0;i<b;++i)g.edge(0,g.B(i));
       for(auto[i,j]:pa.edges)g.edge(g.A(i),g.A(j));
       for(auto[i,j]:pb.edges)g.edge(g.B(i),g.B(j));
       auto rec=[&](auto&&self,Graph g,int c,int from,int left)->void{
         if(c==r){
           for(int l=0;l<=left&&l<(int)hm.size();++l){
             int m=left-l;if(m<0||m>=(int)masks.size())continue;
             for(U mh:hm[l]){
               Graph h=g;
               for(int i=0;i<(int)holes.size();++i)if(mh>>i&1)h.edge(h.C(holes[i].first),h.C(holes[i].second));
               for(U mc:masks[m]){
                 Graph q=h;
                 for(int i=0;i<a;++i)for(int j=0;j<b;++j)if(mc>>(i*b+j)&1)q.edge(q.A(i),q.B(j));
                 bool actual=q.unique();int pred=classify(q);++tested;yes+=actual;
                 if(actual)++families[pred];
                 if(actual!=bool(pred)){cerr<<"MISMATCH n="<<n<<" a="<<a<<" b="<<b<<" r="<<r<<" e="<<e<<" pred="<<pred<<"\n";for(U x:q.N)cerr<<x<<" ";cerr<<"\n";abort();}
               }
             }
           }return;
         }
         for(int j=from;j<(int)options.size();++j){
           auto[x,y]=options[j];int slack=pc(x)+pc(y)-2;if(slack>left)continue;
           Graph h=g;
           for(int i=0;i<a;++i)if(x>>i&1)h.edge(h.C(c),h.A(i));
           for(int i=0;i<b;++i)if(y>>i&1)h.edge(h.C(c),h.B(i));
           self(self,h,c+1,j,left-slack);
         }
       };
       rec(rec,g,0,0,remain);
     }
   }
   cout<<"n="<<n<<" tested="<<tested-start<<" unique="<<yes-oldyes<<"\n";
 }
 cout<<"PASS total="<<tested<<" unique="<<yes<<" families=";for(int i=1;i<=5;++i)cout<<families[i]<<(i==5?'\n':',');
}
