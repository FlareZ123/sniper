#define main plus_one_main
#include "plus_one_ratio68.cpp"
#undef main
// Exact proposed denominator-seven, numerator +3, both deficit regimes.
int main(int argc,char**argv){
 int Gmax=argc>1?atoi(argv[1]):2,Amax=argc>2?atoi(argv[2]):1,Tmax=argc>3?atoi(argv[3]):18;
 int onlyA=argc>4?atoi(argv[4]):-1,onlyRev=argc>5?atoi(argv[5]):-1,onlyU=argc>6?atoi(argv[6]):-1;
 long long profiles=0,cells=0,small=0,reverse=0,muexc=0,gexc=0,cexc=0;
 for(int g=1;g<=Gmax;g++)for(int a=0;a<=Amax;a++){if(onlyA>=0&&a!=onlyA)continue;
  int k=7*g,d=(7*a+3)*g,D=7*a+3;
  for(int rev=0;rev<=1;rev++)for(int u=0;u<=1;u++){
   if((onlyRev>=0&&rev!=onlyRev)||(onlyU>=0&&u!=onlyU))continue;
   int b=d+k*(u+rev);
   set<int> es{0,1,g-1,g,g+1,(3*g-1)/2,3*g/2,(3*g+1)/2,2*g-1,2*g,2*g+1,3*g-1,3*g,4*g,b-1};
   for(int T=2;T<=Tmax;T++)for(int E:es)if(E>=0&&E<b){
    int M=T*b+1+E,W=M+(rev?-k:k),m=rev?W:M,s=rev?(u+1)*M-b:u*M+b,S=W-d*T-k;
    if(m<=k||S<=0)continue;
    int r=T/7,t=T%7,mu,G,c;
    bool chi2=S+E<=2*g,chi3=S+E<=3*g,chi4=S+E<=4*g,chiS=S<=g,chiS2=S<=2*g;
    mu=T==2?2:T==3?3-int(a?chi2:chiS):r+3+(t>=5)-(t==5&&chi3);
    if(a){
     if(T<=3){G=1;c=3;}
     else if(T==4){G=2-int(chi3);c=4;}
     else if(T==5){G=2;c=4;}
     else if(T==6){G=3-int(chi4);c=5;}
     else{G=max(3,r+1+(t>=4)-(t==4&&chi3));c=max(5,r+3+(t>=4));}
    }else{
     if(T==2||(T==3&&chiS))G=1;
     else if(T<=4||(T==5&&chiS2))G=2;
     else G=max(3,r+1+(t>=3)-(t==3&&chiS));
     c=G+2;
    }
    int H=T+18;if(H>=63){cerr<<"height too large\n";return 2;}
    int X=M*((d*(T+4)+k-1)/k+4*a+8);
    // Include explicit minimum-infinite-quotient and long-gap witnesses.
    if(a==0&&b==d&&T>=5){int Q=(M-b+k-1)/k,B=k*Q-12*g;X=max(X,(Q+2)*M+B);}
    for(int j=1;7*j+(a?4:3)<=T;j++){
     int B=0,q=0,v=7*j+4;
     if(a==0&&b==d&&T>=v){int Q=(M-b+k-1)/k;B=k*Q-(21*j+12)*g;q=Q+2;}
     else if(v<T){int lo=M-(v+1)*b;B=lo+(2*g-lo%k+k)%k;q=(B+d*v+k-1)/k+2*(a+1);}
     else if(v==T){B=(a?min(E,3*g):0);q=j*D+6*a+4;}
     else q=3*j+4;
     if(B>=0&&B<M)X=max(X,q*M+(rev?-B:B));
    }
    auto z=run(m,k,s,H,X);profiles++;cells+=z.cells;small+=(a==0);reverse+=rev;muexc+=(T==3&&(a?chi2:chiS))||(t==5&&chi3);gexc+=(a?((T==4&&chi3)||(T==6&&chi4)||(T>=7&&t==4&&chi3)):((T==5&&chiS2)||(T>=7&&t==3&&chiS)));cexc+=(c>G+2);
    uint64_t want=(1ull<<(G+1))-2;
    if(z.mu!=mu||z.gaps!=want){cerr<<"FAIL a="<<a<<" g="<<g<<" T="<<T<<" rev="<<rev<<" u="<<u<<" E="<<E<<" S="<<S<<" mu "<<z.mu<<" vs "<<mu<<" gap "<<z.maxgap<<" vs "<<G<<" gaps="<<z.gaps<<" want="<<want<<" witness="<<z.xmu<<","<<z.hmu<<" / "<<z.xgap<<","<<z.hgap<<" c="<<c<<"\n";return 1;}
   }
  }
 }
 cout<<"PASS profiles="<<profiles<<" cells="<<cells<<" small="<<small<<" reverse="<<reverse<<" mu_exceptions="<<muexc<<" gap_exceptions="<<gexc<<" catenary_separations="<<cexc<<"\n";
}
