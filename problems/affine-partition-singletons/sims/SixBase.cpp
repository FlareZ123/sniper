#define SIX_JETS_LIB
#include "SixJets.cpp"
int main(){init();S s={0,1,17,18,145,179};Jet J(s);J.reduce();Ex ex(J);Small v={1,5,16,1};int R[18][B];ex.slopes(v,R);int vel[12]={0,0,3,0,8,0,4,1,3,0,6,1};U allow=ex.allowed(v);for(int d=0;d<18;d++)if(allow>>d&1){cout<<d;for(int i=0;i<6;i++)cout<<" "<<m(vel[2*i]*aa(d)+vel[2*i+1]*bb(d)+R[d][i]);cout<<"\n";}}
