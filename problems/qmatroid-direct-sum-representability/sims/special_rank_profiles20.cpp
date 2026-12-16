// Exact rank profiles on the full distinguished E-line trace class (q=5).
#define main special_common_unused_main
#include "special_common_orbit20.cpp"
#undef main
#include <map>
int rank3(const array<int,9>& m){if(det3(m))return 3;for(int i=0;i<3;i++)for(int j=i+1;j<3;j++)for(int k=0;k<3;k++)for(int l=k+1;l<3;l++)if(det2(m[3*i+k],m[3*i+l],m[3*j+k],m[3*j+l]))return 2;for(int x:m)if(x)return 1;return 0;}
void commonprofiles(){
 int xs[2]={D[0],D[1]};int direction[Q+1]={};Pt sdir[Q+1];for(int x:P){Pt s=S(x);int k=dir(s);assert(!direction[k]);direction[k]=1;sdir[k]=s;}
 long long mass[2][3][7][2]={};
 for(int c=1;c<Q;c++){int nroots=0;for(int e:D)if(!tr[iv[mu[e][c]]])nroots++;assert(nroots<=2);
  for(int a=0;a<Q;a++){
   bool seen[Q]={},good=true;for(int y:P){Pt t=T(y,a,c);int k=dir(t);if(!direction[k])continue;Pt s=sdir[k];int lam=pn[t.v?mu[s.v][iv[t.v]]:mu[s.u][iv[t.u]]];if(seen[lam]){good=false;break;}seen[lam]=true;}
   int b=ad[1][ne[a]],cc=ad[a][ne[c]],d=ad[ad[1][c]][ne[a]];int rank=(b==0&&cc==0)?6:(b&&cc&&norm[cc]==norm[ne[b]]?8:9);if(!good||(!a&&!d))continue;assert(rank>=8);int na=ad[1][ne[a]];
   array<int,4> Pe[6];for(int h=0;h<6;h++)for(int i=0;i<2;i++)for(int j=0;j<2;j++)Pe[h][2*i+j]=tr[mu[D[h]][mu[xs[i]][mu[c][xs[j]]]]];
   for(int R=0;R<5;R++)for(int Rpp=0;Rpp<5;Rpp++){
    int Rp=mu[c][Rpp];if(c<5&&R==Rp)continue;int phase=c<5?25:20;
    array<int,9> base[6];for(int h=0;h<6;h++){int e=D[h];auto& m=base[h];m={};for(int i=0;i<2;i++)for(int j=0;j<2;j++)m[i*3+j]=Pe[h][i*2+j];for(int i=0;i<2;i++){m[i*3+2]=tr[mu[e][ad[fb[xs[i]]][mu[Rp][xs[i]]]]];m[6+i]=tr[mu[e][ad[ad[fb[xs[i]]][mu[na][xs[i]]]][mu[R][mu[c][xs[i]]]]]];}m[8]=tr[mu[e][mu[R][Rp]]];}
    for(int s=0;s<Q;s+=5){int n1=0,n2=0;for(int h=0;h<6;h++){auto m=base[h];m[8]=(m[8]+tr[mu[D[h]][s]])%5;int r=rank3(m);assert(r>=1);n1+=r==1;n2+=r==2;}assert(n1<=1&&n2<=6&&(n1+n2<=3||(!n1&&n2==6)));mass[rank-8][nroots][n2][n1]+=phase;}
   }
  }
 }
 long long tot=0,rankone=0,constant=0;cout<<"COMMON rank roots_P rank2 rank1 count\n";for(int r=0;r<2;r++)for(int p=0;p<3;p++)for(int y=0;y<7;y++)for(int n1=0;n1<2;n1++)if(mass[r][p][y][n1]){long long m=mass[r][p][y][n1];cout<<r+8<<" "<<p<<" "<<y<<" "<<n1<<" "<<m<<"\n";tot+=m;if(n1)rankone+=m;if(y==6)constant+=m;}assert(tot==177300000&&rankone==1656000&&constant==331200);cout<<"COMMON TOTAL "<<tot<<" rankone="<<rankone<<" constant="<<constant<<endl;
}
void exteriorprofiles(){
 map<array<int,3>,long long> profiles;long long cases=0;
 int bs[3]={1,5,25};
 auto test=[&](int u,int v,int w){int p=mu[v][w],dn=ad[mu[u][p5[u]]][ne[p]];assert(dn);int a=mu[p5[u]][iv[dn]],b=mu[ne[v]][iv[dn]],c=mu[ne[w]][iv[dn]],d=mu[u][iv[dn]];
  int np[5]={},r=0;for(int e:P){array<int,9> mat{};for(int i=0;i<3;i++)for(int j=0;j<3;j++){int x=bs[i],y=bs[j];int z=ad[ad[mu[a][mu[x][y]]][mu[b][mu[x][p5[y]]]]][ad[mu[c][mu[p5[x]][y]]][mu[d][mu[p5[x]][p5[y]]]]];mat[i*3+j]=tr[mu[e][z]];}int rank=rank3(mat);assert(rank>=2);int k=mu[e][iv[dn]],s2=tr[mu[k][p5[k]]];assert((rank==2)==(!u||!tr[e]||!s2));np[rank+(tr[e]!=0)]++;if(!tr[e]){assert(rank==2);r+=s2==0;}}
  assert(np[2]==6&&np[2]+np[3]+np[4]==31);if(u){assert(r<=2&&np[3]==6-r&&np[4]==19+r);}else assert(np[3]==25&&np[4]==0);profiles[{u?1:0,np[3],np[4]}]++;cases++;
 };
 for(int w=1;w<Q;w++)if(norm[w]==4)test(0,1,w);
 for(int v=0;v<Q;v++)for(int w=0;w<Q;w++){int p=mu[v][w];if(p==1)continue;if((1+norm[v]+norm[w]-tr[p]+5)%5)continue;test(1,v,w);}
 assert(cases==3720);cout<<"EXTERIOR nonzero_u rank3 rank4 count\n";for(auto [k,v]:profiles)cout<<k[0]<<" "<<k[1]<<" "<<k[2]<<" "<<v<<"\n";cout<<"EXTERIOR TOTAL "<<cases<<endl;
}
int main(){init();commonprofiles();exteriorprofiles();}
