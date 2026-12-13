#define main plus_one_main
#include "plus_one_ratio68.cpp"
#undef main
// Reduced p=1 (mod 3), numerator -3, both small and large deficits.
int main(int argc,char**argv){
 int Pmax=argc>1?atoi(argv[1]):10,Gmax=argc>2?atoi(argv[2]):1,Amax=argc>3?atoi(argv[3]):2,Tmax=argc>4?atoi(argv[4]):18;
 int onlyP=argc>5?atoi(argv[5]):0,onlyA=argc>6?atoi(argv[6]):-1,onlyRev=argc>7?atoi(argv[7]):-1,onlyU=argc>8?atoi(argv[8]):-1;
 long long profiles=0,cells=0,small=0,reverse=0,muexc=0,gexc=0,blocked=0,cexc=0;
 for(int p=7;p<=Pmax;p+=3){if(onlyP&&p!=onlyP)continue;int jh=(p+2)/3;
  for(int g=1;g<=Gmax;g++)for(int a=1;a<=Amax;a++){if(onlyA>=0&&a!=onlyA)continue;
   int k=p*g,d=(a*p-3)*g,D=a*p-3;
   for(int rev=0;rev<=1;rev++)for(int u=0;u<=1;u++){
    if((onlyRev>=0&&rev!=onlyRev)||(onlyU>=0&&u!=onlyU))continue;
    int b=d+k*(u+rev);
    set<int> es{0,1,g-1,g,g+1,2*g-1,2*g,(5*g-1)/2,5*g/2,3*g,b-1};
    for(int T=2;T<=Tmax;T++)for(int E:es)if(E>=0&&E<b){
     int M=T*b+1+E,W=M+(rev?-k:k),m=rev?W:M,s=rev?(u+1)*M-b:u*M+b,S=W-d*T-k;
     if(m<=k||S<=0)continue;
     int r=T/p,t=T%p,mu,G,c;
     bool chi=S+E<=2*g,chiG=chi&&b>=4*g+S,chiLow=S+E<=5*g&&b>=g+S;
     if(T<=jh-3){mu=T+1;G=T;c=T+2;}
     else if(T==jh-2){mu=T+1;G=max(1,T-int(chiG));c=T+2;}
     else if(T==jh-1){mu=jh-int(chi);G=max(1,jh-1-int(chiLow));c=jh+1-int(S<=2*g);}
     else{mu=r+jh-1+(t>=jh-1)-(t==jh-1&&chi);G=max(jh-1,r+jh-3+(t>=jh-2)-(t==jh-2&&chiG));c=max(jh+1,r+jh-1+(t>=jh-2));}
     int H=T+2*p+4;if(H>=63){cerr<<"height too large\n";return 2;}
     int X=M*((d*(T+4)+k-1)/k+4*a+7);
     auto cover=[&](int v){int B=0,q=0;if(v<T){int lo=M-(v+1)*b,hi=M-1-v*b;B=lo;while(B<=hi&&(k-(B+d*v)%k)%k>3*g)++B;if(B>hi)abort();q=(B+d*v+k-1)/k+2*a;}else {B=min(E,5*g);q=(d*(v+2)+B+k-1)/k+3;} X=max(X,q*M+(rev?-B:B));};
     for(int v=2;v<=min(T,jh-1);v++)cover(v);
     for(int j=1;p*j+jh-2<=T;j++)cover(p*j+jh-2);
     auto z=run(m,k,s,H,X);profiles++;cells+=z.cells;small+=(a==1);reverse+=rev;muexc+=chi&&t==jh-1;gexc+=(t==jh-2&&chiG)||(T==jh-1&&chiLow);blocked+=t==jh-2&&chi&&!chiG;cexc+=(c>G+2);
     uint64_t want=(1ull<<(G+1))-2;
     if(z.mu!=mu||z.gaps!=want){cerr<<"FAIL p="<<p<<" a="<<a<<" g="<<g<<" T="<<T<<" rev="<<rev<<" u="<<u<<" E="<<E<<" S="<<S<<" mu "<<z.mu<<" vs "<<mu<<" gap "<<z.maxgap<<" vs "<<G<<" gaps="<<z.gaps<<" want="<<want<<" witness="<<z.xmu<<","<<z.hmu<<" / "<<z.xgap<<","<<z.hgap<<" c="<<c<<"\n";return 1;}
    }
   }
  }
 }
 cout<<"PASS profiles="<<profiles<<" cells="<<cells<<" small="<<small<<" reverse="<<reverse<<" mu_exceptions="<<muexc<<" gap_exceptions="<<gexc<<" blocked="<<blocked<<" catenary_separations="<<cexc<<"\n";
}
