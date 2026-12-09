/* Independent exact counting of split quadratic perturbations of the
   hyperbolic 4-space, by literal projective zeros.  Compile with
   g++ -O3 -march=native -std=c++17 -DPRIME=q determinant_count.cpp -o detcount
   q in {2,3,4,5,7,8,9}; no tensor recognizer or rank classifier is called. */
#include "flattening_geometry.cpp"
using namespace std;using FG::q;using FG::F;using U=uint64_t;using V=array<int,4>;using C=array<int,10>;
int d(V v){return F.det(v[0],v[1],v[2],v[3]);}
int polar(V u,V v){return F.sub(F.a[F.m[u[0]][v[3]]][F.m[u[3]][v[0]]],F.a[F.m[u[1]][v[2]]][F.m[u[2]][v[1]]]);}
C quad(V u,V v){C c{};int k=0;for(int i=0;i<4;i++)for(int j=i;j<4;j++)c[k++]=i==j?F.m[u[i]][v[i]]:F.a[F.m[u[i]][v[j]]][F.m[u[j]][v[i]]];return c;}
int main(){vector<V> P;for(int i=0;i<4;i++){int n=1;for(int j=0;j<i;j++)n*=q;for(int z=0;z<n;z++){int a=z;V v{};v[i]=1;for(int j=0;j<i;j++){v[j]=a%q;a/=q;}P.push_back(v);}}int h=(q+1)*(q+1),a=q*(q*q-1),L=q*q*q*q-q*q*q-q,eps=q%2;assert(P.size()==h+a);int n=P.size();vector<vector<int>> p(n,vector<int>(n));vector<int> dq(n);for(int i=0;i<n;i++){dq[i]=d(P[i]);for(int j=0;j<n;j++)p[i][j]=polar(P[i],P[j]);}assert(count(dq.begin(),dq.end(),0)==h);U S1=0,S2=0,R3=0,R2=0;vector<U> good;C base=quad({1,0,0,0},{0,0,0,1}),b=quad({0,1,0,0},{0,0,1,0});for(int k=0;k<10;k++)base[k]=F.sub(base[k],b[k]);auto append=[&](C c){for(int l=1;l<q;l++){U z=0;for(int k=9;k>=0;k--)z=z*q+F.m[l][c[k]];good.push_back(z);}};append(base);
 for(int i=0;i<n;i++)for(int j=i;j<n;j++){int zc[q]={},extra=0;for(int k=0;k<n;k++){int r=F.m[p[i][k]][p[j][k]];if(!r){if(!dq[k])extra++;continue;}int c=F.m[F.n[dq[k]]][F.iv[r]];zc[c]++;}V u{P[i][3],F.n[P[i][2]],F.n[P[i][1]],P[i][0]},v{P[j][3],F.n[P[j][2]],F.n[P[j][1]],P[j][0]};C r=quad(u,v);for(int c=1;c<q;c++){int zeros=1+(q-1)*(extra+zc[c]);if(zeros==q*q*q+q*q-q){if(i==j)S1++;else S2++;C Q=base;for(int k=0;k<10;k++)Q[k]=F.a[Q[k]][F.m[c][r[k]]];append(Q);}else if(zeros==q*q*q)R3++;else if(zeros==2*q*q*q-q*q)R2++;else assert(zeros==q*q*q-q*q+q||zeros==q*q);}}
 U expected1=U(h)*(q-1)+U(a)*(q-2-eps)/2,expected2=(2*U(h)*L+U(a)*(L+eps))/4,expected3=(U(h)*q*q*(q-1)+U(a)*(q*q*q+eps))/2,D=U(q)*q*h/2;assert(S1==expected1&&S2==expected2&&R3==expected3&&R2==D);U all=good.size();sort(good.begin(),good.end());auto last=unique(good.begin(),good.end());U distinct=last-good.begin(),dup=all-distinct;assert(dup==U(q-1)*(q-2)*D/2);U O4=2*U(q)*q*(q*q-1)*(q*q-1),G3=U(q*q*q-1)*(q*q*q-q)*(q*q*q-q*q),G2=U(q*q-1)*(q*q-q),G42=U(q*q+1)*(q*q+q+1),A=U(q)*q*(q-1)*(q-1)/2;
 U N1=U(q*q*q*q-1)*(q*q*q*q-1)/(q-1),N2=(G42-A)*(G42-A)*G2,N3=U(h)*h*G3+U(q-1)*R3*a*a+U(q-1)*D*h*(q-1)*(q-1)*2*(q-1)*q*q,N4=distinct*O4;cout<<"q="<<q<<" S1="<<S1<<" S2="<<S2<<" R3="<<R3<<" R2="<<R2<<" dup="<<dup<<" N="<<N1<<","<<N2<<","<<N3<<","<<N4<<" total="<<N1+N2+N3+N4<<"\n";
}
