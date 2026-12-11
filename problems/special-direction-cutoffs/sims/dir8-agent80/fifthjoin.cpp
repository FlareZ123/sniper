#define main join_main
#include "join.cpp"
#undef main
int main(){p=37;prep();auto D=orbits();int root[MAX];for(int s=1;s<p;s++)root[P[5][s]]=s;uint64_t leads=0,shifts=0,pass3=0,pass2=0,pass1=0;
 for(auto ds:D){auto l=leading(ds,1);
 for(int K=0;K<p;K++){
 Dir a;a[0]=1;bool ok=true;for(int j=1;j<8;j++){a[j]=M[l[j]][mod(K-ds[j])];if(!a[j])ok=false;}if(!ok)continue;
 for(int r=0;r<=5;r++){int v=r==5?a[0]:0;for(int j=1;j<8;j++)v=add(v,M[a[j]][P[r][ds[j]]]);assert(v==0);}
 leads++;Dir s;for(int i=0;i<8;i++){s[i]=root[a[i]];assert(P[5][s[i]]==a[i]);}
 array<int,8> ord={0,1,2,3,4,5,6,7};Solve sol(ds,4,ord);array<int,8>b{};b[2]=1;sol.complete(b);
 for(int v=0;v<p;v++){
 shifts++;Dir t;int coeff[8][4];for(int i=0;i<8;i++){t[i]=M[M[b[i]][v]][inv[M[5][P[4][s[i]]]]];int u=t[i],w=s[i];
 coeff[i][0]=mod(P[5][u]+21*P[3][u]+26*u);
 coeff[i][1]=M[w][mod(5*P[4][u]+63*P[2][u]+26)];
 coeff[i][2]=M[P[2][w]][mod(10*P[3][u]+63*u)];
 coeff[i][3]=M[P[3][w]][mod(10*P[2][u]+21)];
 }
 auto check=[&](int d){for(int r=0;r<=d;r++){int z=0;for(int i=0;i<8;i++){auto uv=form(ds[i]);z=add(z,M[coeff[i][d]][M[P[d-r][uv[0]]][P[r][uv[1]]]]);}if(z)return false;}return true;};
 if(!check(3))continue;pass3++;if(!check(2))continue;pass2++;if(!check(1))continue;pass1++;
 int constant=16;for(int i=0;i<8;i++)constant=add(constant,coeff[i][0]);if(constant)continue;
 cout<<"WITNESS p37 degree5\n";return 1;
 }}
 }
 cout<<"NO degree5 p37 orbits="<<D.size()<<" leads="<<leads<<" shifts="<<shifts<<" pass3="<<pass3<<" pass2="<<pass2<<" pass1="<<pass1<<endl;return 0;}
