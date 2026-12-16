#include <bits/stdc++.h>
using namespace std;const int N=969,M=42,INF=100000000;
int L[7][N+1],E[7][N+1][M+1],U[7][N+1][M+1],D[7][N+1][M+1],G[7][N+1],S[7][N+1];
long long turan(int r,int m){if(m<r)return 0;long long t=1;for(int i=0;i<r;i++)t*=m/r+(i<m%r);return t;}

using P=pair<int,int>;
struct Hull{vector<P> h;void push(int d,int p){while(h.size()>=2){auto [a,b]=h[h.size()-2];auto [c,e]=h.back();if(1LL*(c-a)*(p-e)>1LL*(e-b)*(d-c))break;h.pop_back();}h.push_back({d,p});}
bool costok(int m,int total,int budget)const{if(h.empty()||total<m*h.front().first||total>m*h.back().first)return false;if(h.size()==1)return 1LL*m*h[0].second<=budget;for(int i=1;i<(int)h.size();i++){auto [a,b]=h[i-1];auto[c,e]=h[i];if(total<=m*c)return 1LL*m*b*(c-a)+1LL*(total-m*a)*(e-b)<=1LL*budget*(c-a);}return false;}};
// Gap bounds precomputed externally as minimal allowed support S, with exact support cap gap optional.
// D is shadow of a deletion on m available vertices, including shadow cliques using vertices
// which were in a maximum clique before deletion but no longer are.
int main(){for(int r=2;r<=6;r++)for(int b=0;b<=N;b++){cin>>L[r][b]>>S[r][b];G[r][b]=L[r][b];}
 for(int r=2;r<=6;r++){
  for(int m=0;m<=M;m++){E[r][0][m]=m==0?0:INF;U[r][0][m]=0;D[r][0][m]=(m+r-2)/(r-1);} // no r-cliques after deletion
  int gains=0;
  for(int b=1;b<=N;b++){
   int best=INF;
   for(int m=0;m<=M;m++){
    int x=INF;
    if(m>=S[r][b] && m<=r*b && turan(r,m)>=b){
     if(r==2)x=m;
     else{
      int lo=max(1,b-(int)min<long long>(b,turan(r,m-1))),hi=r*b/m;
      for(int d=lo;d<=hi;d++){
       int rem=b-d;
       long long den=turan(r-1,m-2);if(rem&&den==0)continue;
       int miss=rem?(rem+den-1)/den:0;
       if(m-1-miss<0)continue;
       int a=U[r-1][d][m-1-miss],c=max(d,D[r][rem][m-1]);
       if(a<INF&&c<INF)x=min(x,a+c);
      }
      x=max(x,L[r][b]);
      if(x<INF){
       // All-vertex incidence constraints, at this exact support size.
       vector<array<int,3>> opts;
       for(int d=lo;d<=b;d++){
        int rem=b-d;long long den=turan(r-1,m-2);if(rem&&den==0)continue;int miss=rem?(rem+den-1)/den:0;
        if(m-1-miss<0)continue;int a=U[r-1][d][m-1-miss],c=max(d,D[r][rem][m-1]);if(a<INF&&c<INF)opts.push_back({d,a,c});
       }
       for(int tries=0;tries<40;tries++,x++){
        Hull h0,h1,h2;for(auto [d,a,c]:opts)if(a+c<=x){h0.push(d,a);h1.push(d,c);h2.push(d,a+c);}
        if(h0.costok(m,r*b,(r-1)*x)&&h1.costok(m,r*b,(m-r+1)*x)&&h2.costok(m,r*b,m*x))break;
       }
      }
     }
    }
    E[r][b][m]=x;best=min(best,x);U[r][b][m]=best;
    // min over all possible surviving high support counts m' <= m.
    int y=INF;for(int k=0;k<=m;k++)if(E[r][b][k]<INF)y=min(y,E[r][b][k]+(m-k+r-2)/(r-1));
    D[r][b][m]=y;
   }
   int large=INF;
   if(r==2){if(r*b>M)large=M+1;}
   else for(int d=1;d<=r*b/(M+1);d++)large=min(large,G[r-1][d]+max(d,G[r][b-d]));
   G[r][b]=max(L[r][b],min(best,large));
   if(G[r][b]>L[r][b])gains++;
   // strengthen conditional bounds for this b using the new universal result.
   for(int m=0;m<=M;m++){E[r][b][m]=max(E[r][b][m],G[r][b]);U[r][b][m]=max(U[r][b][m],G[r][b]);D[r][b][m]=max(D[r][b][m],G[r][b]);}
  }
  cerr<<"rank "<<r<<" gains "<<gains<<"\n";
 }
 for(int r=2;r<=6;r++)for(int b=0;b<=N;b++){cout<<r<<" "<<b<<" "<<G[r][b];for(int m=0;m<=M;m++)cout<<" "<<E[r][b][m];cout<<"\n";}
}
