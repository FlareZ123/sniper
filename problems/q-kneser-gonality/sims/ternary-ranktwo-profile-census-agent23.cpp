// Exact enumeration of nonnegative integer high-restriction profiles for q=3,h=2.
// Matrix type (a,b,c,d) in lexicographic order, det A and det(A-I) nonzero.
#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using ll=long long;
int main(int argc,char**argv){
 int M=27;if(argc>1)M=stoi(argv[1]);
 vector<array<int,4>> T;
 for(int a=0;a<3;a++)for(int b=0;b<3;b++)for(int c=0;c<3;c++)for(int d=0;d<3;d++)if((a*d-b*c)%3&&((a-1)*(d-1)-b*c)%3)T.push_back({a,b,c,d});
 assert(T.size()==27);
 vector<vector<int>> rows;
 for(auto z:vector<array<int,2>>{{1,0},{0,1},{1,1},{1,2}})for(int x=0;x<3;x++)for(int y=0;y<3;y++)if((x||y)&&(x!=z[0]||y!=z[1])){
  vector<int> row;for(int i=0;i<27;i++)if((T[i][0]*z[0]+T[i][1]*z[1])%3==x&&(T[i][2]*z[0]+T[i][3]*z[1])%3==y)row.push_back(i);rows.push_back(row);
 }
 // Verify parametric representation: constant and all free coordinate basis directions.
 auto make=[&](int a,int b,int c,int d,int e,int f,int g,int h){return array<int,27>{
  a-b-c+g+h,-b+d+g,-a+b+c+f-g,M+b-d-f-g-h,-a+b+c+e-g,M+b-d-e-g-h,a-b-c+d+g,-b+g+h,a-c+g,b+c-g,M-b-c-f,-a+c+f,M-b-c-e,-a+c+e,a,b,-M+c+d+e+f+g+h,M-c-d-f,M-e-g-h,M-c-d-e,c,d,e,M-f-g-h,f,g,h};};
 auto v0=make(0,0,0,0,0,0,0,0);for(auto row:rows){int sum=0;for(int i:row)sum+=v0[i];assert(sum==M);}
 for(int j=0;j<8;j++){array<int,8> u{};u[j]=1;auto v=make(u[0],u[1],u[2],u[3],u[4],u[5],u[6],u[7]);for(auto row:rows){int sum=0;for(int i:row)sum+=v[i]-v0[i];assert(sum==0);}}
 // Row-reduction in GF(101) proves rank at least 19 over Q; 8 independent free directions prove equality.
 vector<array<int,27>> A;for(auto row:rows){array<int,27> r{};for(int i:row)r[i]=1;A.push_back(r);}
 int rank=0;for(int j=0;j<27;j++){int k=rank;while(k<(int)A.size()&&!A[k][j])k++;if(k==(int)A.size())continue;swap(A[k],A[rank]);int inv=1;while(inv*A[rank][j]%101!=1)inv++;for(int i=j;i<27;i++)A[rank][i]=A[rank][i]*inv%101;for(int k2=rank+1;k2<(int)A.size();k2++){int c=A[k2][j];for(int i=j;i<27;i++)A[k2][i]=(A[k2][i]+101*101-c*A[rank][i])%101;}rank++;}assert(rank==19);
 ll count[28][8]{};ll total=0;
 for(int b=0;b<=M;b++)for(int c=0;c<=M-b;c++)for(int g=0;g<=b+c;g++)for(int d=max(0,b-g);d<=M-c;d++)for(int h=max(0,b-g);h<=M-g;h++){
  int efmax=min({M-b-c,M-c-d,M-g-h,M+b-d-g-h});if(efmax<0)continue;
  int efmin=max(0,M-c-d-g-h);
  int amin=max({0,c-g,b+c-g-h,b+c-d-g});
  for(int e=0;e<=efmax;e++)for(int f=max(0,efmin-e);f<=efmax;f++){
   int amax=min({M,b+c+min(e,f)-g,c+min(e,f)});if(amax<amin)continue;
   for(int a=amin;a<=amax;a++){
    auto v=make(a,b,c,d,e,f,g,h);int s=0,H=0;for(int u:v){assert(u>=0&&u<=M);s+=(u>0);H+=(u==M);}assert(H<=7);count[s][H]++;total++;
   }
  }
 }
 cout<<"M="<<M<<" rank="<<rank<<" total="<<total<<"\n";
 for(int s=0;s<=27;s++){ll n=0;for(int H=0;H<=7;H++)n+=count[s][H];if(n){cout<<s<<" "<<n<<" :";for(int H=0;H<=7;H++)if(count[s][H])cout<<" "<<H<<"="<<count[s][H];cout<<"\n";}}
 if(M==27){
  ll expected[28]={0,0,0,0,0,0,0,12,0,0,0,390,312,624,390,12714,10634,57408,44070,496990,332670,2694510,2854020,13680420,22674444,74622873,84779838,90972466};
  for(int s=0;s<=27;s++){ll n=0;for(int H=0;H<=7;H++)n+=count[s][H];assert(n==expected[s]);}
  assert(total==293234785&&count[11][3]==390&&count[12][2]==312&&count[13][1]==624&&count[14][0]==390);
 }
}
